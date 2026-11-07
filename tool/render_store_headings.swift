// Center the existing phone imagery and render clean vector headings.
import CoreGraphics
import CoreText
import Darwin
import Foundation
import ImageIO
import UniformTypeIdentifiers

enum ArtworkLanguage: String, CaseIterable {
    case russian = "ru-RU"
    case english = "en-US"

    var headings: [[String]] {
        switch self {
        case .russian:
            return [
                ["Деньги", "под контролем"],
                ["Записывай", "на ходу"],
                ["Вся история", "под рукой"],
                ["Финансы", "по твоим правилам"],
            ]
        case .english:
            return [
                ["Your money", "under control"],
                ["Track spending", "on the go"],
                ["Your history", "at a glance"],
                ["Your finances", "your way"],
            ]
        }
    }
}

struct HeadingRenderError: Error, CustomStringConvertible {
    let description: String
}

func makeFont(_ graphicsFont: CGFont, size: CGFloat) -> CTFont {
    let base = CTFontCreateWithGraphicsFont(graphicsFont, size, nil, nil)
    let descriptor = CTFontDescriptorCreateWithAttributes([
        kCTFontVariationAttribute: [NSNumber(value: 0x77676874): 700.0],
    ] as CFDictionary)
    return CTFontCreateCopyWithAttributes(base, size, nil, descriptor)
}

func makeLine(_ text: String, font: CTFont) -> CTLine {
    let attributes = [
        kCTFontAttributeName: font,
        kCTForegroundColorAttributeName: CGColor(
            srgbRed: 244.0 / 255, green: 248.0 / 255,
            blue: 245.0 / 255, alpha: 1
        ),
    ] as CFDictionary
    let string = CFAttributedStringCreate(nil, text as CFString, attributes)!
    return CTLineCreateWithAttributedString(string)
}

func phoneCenters(in context: CGContext, width: Int, height: Int) throws -> [CGFloat] {
    guard let data = context.data else {
        throw HeadingRenderError(description: "Cannot inspect phone placement")
    }
    let pixels = data.assumingMemoryBound(to: UInt8.self)
    let cardWidth = width / 4
    let firstRow = Int(Double(height) * 0.27)
    let lastRow = Int(Double(height) * 0.49)
    let requiredHits = Int(Double(lastRow - firstRow) * 0.55)
    var centers: [CGFloat] = []

    for column in 0..<4 {
        let origin = column * cardWidth
        var runStart = 0
        var runLength = 0
        var bestStart = 0
        var bestLength = 0
        for offset in 0..<cardWidth {
            var hits = 0
            for row in firstRow..<lastRow {
                let index = row * context.bytesPerRow + (origin + offset) * 4
                let red = Int(pixels[index])
                let green = Int(pixels[index + 1])
                let blue = Int(pixels[index + 2])
                let minimum = min(red, green, blue)
                let maximum = max(red, green, blue)
                if minimum >= 175 && maximum - minimum <= 58 {
                    hits += 1
                }
            }
            if hits >= requiredHits {
                if runLength == 0 {
                    runStart = offset
                }
                runLength += 1
                if runLength > bestLength {
                    bestStart = runStart
                    bestLength = runLength
                }
            } else {
                runLength = 0
            }
        }
        guard bestLength >= Int(Double(cardWidth) * 0.45),
              bestLength <= Int(Double(cardWidth) * 0.92) else {
            throw HeadingRenderError(
                description: "Cannot identify phone screen in card \(column + 1)"
            )
        }
        centers.append(CGFloat(origin + bestStart) + CGFloat(bestLength) / 2)
    }
    return centers
}

func centerPhoneArtwork(
    _ source: CGImage, centers: [CGFloat], in context: CGContext,
    width: Int, height: Int
) throws {
    let cardWidth = width / 4
    let phoneStripWidth = Int(Double(cardWidth) * 0.78)
    let targetLeft = (cardWidth - phoneStripWidth) / 2
    for column in 0..<4 {
        let origin = column * cardWidth
        let sourceLeft = Int(
            (centers[column] - CGFloat(origin) - CGFloat(phoneStripWidth) / 2)
                .rounded()
        )
        let sourceRight = sourceLeft + phoneStripWidth
        guard sourceLeft > 0, sourceRight < cardWidth else {
            throw HeadingRenderError(
                description: "Phone in card \(column + 1) has insufficient side space"
            )
        }
        // Keep the complete phone strip rigid; resize only its background sides.
        let strips = [
            (0, sourceLeft, 0, targetLeft),
            (sourceLeft, phoneStripWidth, targetLeft, phoneStripWidth),
            (sourceRight, cardWidth - sourceRight,
             targetLeft + phoneStripWidth, cardWidth - targetLeft - phoneStripWidth),
        ]
        for (sourceX, sourceWidth, targetX, targetWidth) in strips {
            guard let strip = source.cropping(to: CGRect(
                x: origin + sourceX, y: 0, width: sourceWidth, height: height
            )) else {
                throw HeadingRenderError(description: "Cannot prepare artwork strip")
            }
            context.draw(strip, in: CGRect(
                x: origin + targetX, y: 0, width: targetWidth, height: height
            ))
        }
        // Preserve the original cut-edge pixels so adjacent backgrounds still join.
        for edge in [origin, origin + cardWidth - 1] {
            guard let strip = source.cropping(to: CGRect(
                x: edge, y: 0, width: 1, height: height
            )) else {
                throw HeadingRenderError(description: "Cannot preserve panorama seam")
            }
            context.draw(strip, in: CGRect(x: edge, y: 0, width: 1, height: height))
        }
    }
}

func headingsFit(_ font: CTFont, centers: [CGFloat], cardWidth: CGFloat) -> Bool {
    for language in ArtworkLanguage.allCases {
        for (column, lines) in language.headings.enumerated() {
            let left = CGFloat(column) * cardWidth + cardWidth * 0.06
            let right = CGFloat(column + 1) * cardWidth - cardWidth * 0.06
            let maximumWidth = 2 * min(centers[column] - left, right - centers[column])
            for text in lines {
                let line = makeLine(text, font: font)
                if CTLineGetBoundsWithOptions(line, [.useGlyphPathBounds]).width
                    > maximumWidth {
                    return false
                }
            }
        }
    }
    return true
}

func renderHeadings() throws {
    let arguments = CommandLine.arguments
    guard arguments.count == 4,
          let language = ArtworkLanguage(rawValue: arguments[3]) else {
        throw HeadingRenderError(
            description: "Usage: render_store_headings.swift input.png output.png ru-RU|en-US"
        )
    }
    let sourceURL = URL(fileURLWithPath: arguments[1])
    let outputURL = URL(fileURLWithPath: arguments[2])
    let fontURL = URL(fileURLWithPath: "store/graphics/fonts/Manrope.ttf")
    guard let source = CGImageSourceCreateWithURL(sourceURL as CFURL, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil),
          let provider = CGDataProvider(url: fontURL as CFURL),
          let graphicsFont = CGFont(provider) else {
        throw HeadingRenderError(description: "Cannot read artwork or Manrope font")
    }

    let width = 4824
    let height = 2622
    let fullWidth = CGFloat(width)
    let fullHeight = CGFloat(height)
    let cardWidth = fullWidth / 4
    let colorSpace = CGColorSpace(name: CGColorSpace.sRGB)!
    guard let context = CGContext(
        data: nil, width: width, height: height, bitsPerComponent: 8,
        bytesPerRow: width * 4, space: colorSpace,
        bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue
            | CGBitmapInfo.byteOrder32Big.rawValue
    ) else {
        throw HeadingRenderError(description: "Cannot create artwork canvas")
    }
    context.interpolationQuality = .high
    context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))
    let originalCenters = try phoneCenters(in: context, width: width, height: height)
    guard let artwork = context.makeImage() else {
        throw HeadingRenderError(description: "Cannot prepare phone artwork")
    }
    try centerPhoneArtwork(
        artwork, centers: originalCenters, in: context, width: width, height: height
    )
    let actualCenters = try phoneCenters(in: context, width: width, height: height)
    let centers = (0..<4).map { CGFloat($0) * cardWidth + cardWidth / 2 }
    for column in 0..<4 {
        guard abs(actualCenters[column] - centers[column]) <= 1.5 else {
            throw HeadingRenderError(
                description: "Phone in card \(column + 1) is not centered"
            )
        }
    }

    let emerald = CGColor(
        srgbRed: 6.0 / 255, green: 76.0 / 255,
        blue: 62.0 / 255, alpha: 1
    )
    context.setFillColor(emerald)
    context.fill(CGRect(
        x: 0, y: fullHeight * 0.815, width: fullWidth,
        height: fullHeight * 0.185
    ))
    let transparentEmerald = emerald.copy(alpha: 0)!
    let gradient = CGGradient(
        colorsSpace: colorSpace,
        colors: [transparentEmerald, emerald] as CFArray,
        locations: [0, 1]
    )!
    context.drawLinearGradient(
        gradient,
        start: CGPoint(x: 0, y: fullHeight * 0.787),
        end: CGPoint(x: 0, y: fullHeight * 0.815),
        options: []
    )

    var fontSize = cardWidth * 0.11
    var font = makeFont(graphicsFont, size: fontSize)
    while !headingsFit(font, centers: centers, cardWidth: cardWidth) {
        fontSize -= 1
        guard fontSize >= cardWidth * 0.055 else {
            throw HeadingRenderError(description: "Insufficient space for safe headings")
        }
        font = makeFont(graphicsFont, size: fontSize)
    }
    context.setShouldAntialias(true)
    context.setShouldSmoothFonts(false)
    context.textMatrix = .identity
    for (column, lines) in language.headings.enumerated() {
        for (row, text) in lines.enumerated() {
            let topBaseline = row == 0 ? 0.103 : 0.160
            let line = makeLine(text, font: font)
            let bounds = CTLineGetBoundsWithOptions(line, [.useGlyphPathBounds])
            context.textPosition = CGPoint(
                x: centers[column] - bounds.midX,
                y: fullHeight * (1 - topBaseline)
            )
            CTLineDraw(line, context)
        }
    }

    guard let result = context.makeImage(),
          let destination = CGImageDestinationCreateWithURL(
              outputURL as CFURL, UTType.png.identifier as CFString, 1, nil
          ) else {
        throw HeadingRenderError(description: "Cannot create output PNG")
    }
    CGImageDestinationAddImage(destination, result, nil)
    guard CGImageDestinationFinalize(destination) else {
        throw HeadingRenderError(description: "Cannot save output PNG")
    }
    print("Rendered \(language.rawValue) headings with Manrope weight 700, size \(fontSize)")
    print("Phone centers before: \(originalCenters)")
    print("Phone centers after: \(actualCenters); card centers: \(centers)")
}

do {
    try renderHeadings()
} catch {
    FileHandle.standardError.write(Data("\(error)\n".utf8))
    exit(1)
}
