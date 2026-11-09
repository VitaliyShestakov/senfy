// Recompose existing Senfy marketing art; never run the Flutter application.
import CoreGraphics
import CoreText
import Darwin
import Foundation
import ImageIO
import UniformTypeIdentifiers

struct ArtworkError: Error, CustomStringConvertible {
    let description: String
}
struct Catalog: Decodable { let localizations: [Localization] }
struct Localization: Decodable {
    let folder: String
    let headings: [[String]]
}
struct Device {
    let id: String
    let width: Int
    let height: Int
}
let devices = [
    Device(id: "iphone", width: 1206, height: 2622),
    Device(id: "ipad-13", width: 2064, height: 2752),
    Device(id: "iphone-duo-outer", width: 1398, height: 2034),
    Device(id: "iphone-duo-inner", width: 2007, height: 2853),
]
let names = ["01-overview", "02-new-expense", "03-history", "04-settings"]
let files = FileManager.default
let onlyAdapted = CommandLine.arguments.contains("--adapted-only")
let root = URL(fileURLWithPath: "store/app_store")
let graphics = root.appendingPathComponent("graphics")

struct Bezel {
    let image: CGImage
    let screen: CGRect
    let mask: CGImage
}

func screenMask(_ image: CGImage) throws -> CGImage {
    let width = image.width
    let height = image.height
    guard let context = CGContext(data: nil, width: width, height: height,
                                  bitsPerComponent: 8, bytesPerRow: width * 4,
                                  space: CGColorSpace(name: CGColorSpace.sRGB)!,
                                  bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
                                    | CGBitmapInfo.byteOrder32Big.rawValue) else {
        throw ArtworkError(description: "Cannot inspect device screen aperture")
    }
    context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))
    let pixels = context.data!.assumingMemoryBound(to: UInt8.self)
    let seed = (height / 2) * width + width / 2
    guard pixels[seed * 4 + 3] < 128 else {
        throw ArtworkError(description: "Expected a transparent screen aperture")
    }
    // Fill only the transparent region connected to the screen center. This
    // excludes transparent exterior corners and preserves asymmetric Duo edges.
    var mask = [UInt8](repeating: 0, count: width * height)
    var queue = [seed]
    queue.reserveCapacity(width * height)
    mask[seed] = 255
    var cursor = 0
    while cursor < queue.count {
        let current = queue[cursor]
        cursor += 1
        let x = current % width
        let y = current / width
        for neighbor in [x > 0 ? current - 1 : -1,
                         x + 1 < width ? current + 1 : -1,
                         y > 0 ? current - width : -1,
                         y + 1 < height ? current + width : -1] {
            if neighbor >= 0 && mask[neighbor] == 0 && pixels[neighbor * 4 + 3] < 128 {
                mask[neighbor] = 255
                queue.append(neighbor)
            }
        }
    }
    guard let provider = CGDataProvider(data: Data(mask) as CFData),
          let result = CGImage(width: width, height: height, bitsPerComponent: 8,
                               bitsPerPixel: 8, bytesPerRow: width,
                               space: CGColorSpaceCreateDeviceGray(),
                               bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.none.rawValue),
                               provider: provider, decode: nil, shouldInterpolate: true,
                               intent: .defaultIntent) else {
        throw ArtworkError(description: "Cannot create device screen aperture mask")
    }
    return result
}

func readBezel(_ device: Device) throws -> Bezel {
    let image = try read(graphics.appendingPathComponent("sources/bezels/\(device.id).png"))
    let origins: [String: CGPoint] = [
        "ipad-13": CGPoint(x: 118, y: 124),
        "iphone-duo-outer": CGPoint(x: 88, y: 80),
        "iphone-duo-inner": CGPoint(x: 120, y: 120),
    ]
    guard let origin = origins[device.id] else {
        throw ArtworkError(description: "Unknown device bezel: \(device.id)")
    }
    return Bezel(image: image, screen: CGRect(origin: origin, size: CGSize(
        width: device.width, height: device.height
    )), mask: try screenMask(image))
}

func read(_ url: URL) throws -> CGImage {
    guard let source = CGImageSourceCreateWithURL(url as CFURL, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
        throw ArtworkError(description: "Cannot read image: \(url.path)")
    }
    return image
}
func canvas(_ width: Int, _ height: Int) throws -> CGContext {
    guard let result = CGContext(
        data: nil, width: width, height: height, bitsPerComponent: 8,
        bytesPerRow: width * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!,
        bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue
            | CGBitmapInfo.byteOrder32Big.rawValue
    ) else { throw ArtworkError(description: "Cannot create image canvas") }
    result.interpolationQuality = .high
    return result
}
func write(_ image: CGImage, _ url: URL) throws {
    try files.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    guard let destination = CGImageDestinationCreateWithURL(
        url as CFURL, UTType.png.identifier as CFString, 1, nil
    ) else { throw ArtworkError(description: "Cannot write: \(url.path)") }
    CGImageDestinationAddImage(destination, image, nil)
    guard CGImageDestinationFinalize(destination) else {
        throw ArtworkError(description: "Cannot finish: \(url.path)")
    }
}
func font(_ graphicsFont: CGFont, _ size: CGFloat) -> CTFont {
    let base = CTFontCreateWithGraphicsFont(graphicsFont, size, nil, nil)
    let descriptor = CTFontDescriptorCreateWithAttributes([
        kCTFontVariationAttribute: [NSNumber(value: 0x77676874): 700.0],
    ] as CFDictionary)
    return CTFontCreateCopyWithAttributes(base, size, nil, descriptor)
}
func line(_ text: String, _ font: CTFont) -> CTLine {
    CTLineCreateWithAttributedString(NSAttributedString(string: text, attributes: [
        NSAttributedString.Key(kCTFontAttributeName as String): font,
        NSAttributedString.Key(kCTForegroundColorAttributeName as String):
            CGColor(srgbRed: 244.0/255, green: 248.0/255, blue: 245.0/255, alpha: 1),
    ]))
}
func fittingFont(_ graphicsFont: CGFont, _ device: Device, _ locales: [Localization]) -> CTFont {
    var size = CGFloat(device.width) * 0.08
    while size > 24 {
        let candidate = font(graphicsFont, size)
        let fits = locales.allSatisfy { locale in
            locale.headings.flatMap { $0 }.allSatisfy { text in
                CTLineGetBoundsWithOptions(line(text, candidate), [.useGlyphPathBounds]).width
                    <= CGFloat(device.width) * 0.88
            }
        }
        if fits { return candidate }
        size -= 1
    }
    return font(graphicsFont, size)
}
func adapt(_ screen: CGImage, _ bezel: Bezel, _ background: CGImage, _ device: Device,
           _ heading: [String], _ headingFont: CTFont) throws -> CGImage {
    let context = try canvas(device.width, device.height)
    let width = CGFloat(device.width)
    let height = CGFloat(device.height)
    context.draw(background, in: CGRect(x: 0, y: 0, width: width, height: height))
    let scale = min(height * 0.70 / CGFloat(bezel.image.height),
                    width * 0.88 / CGFloat(bezel.image.width))
    let bounds = CGRect(x: (width - CGFloat(bezel.image.width) * scale) / 2,
                        y: height * 0.06,
                        width: CGFloat(bezel.image.width) * scale,
                        height: CGFloat(bezel.image.height) * scale)
    let outline = CGPath(roundedRect: bounds.insetBy(dx: bounds.width * 0.04,
                                                    dy: bounds.height * 0.02),
                         cornerWidth: bounds.width * 0.09,
                         cornerHeight: bounds.width * 0.09, transform: nil)
    context.saveGState()
    context.setShadow(offset: CGSize(width: 0, height: -18), blur: 40,
                      color: CGColor(srgbRed: 0, green: 0.12, blue: 0.08, alpha: 0.26))
    context.addPath(outline)
    context.setFillColor(CGColor(srgbRed: 0.02, green: 0.04, blue: 0.04, alpha: 1))
    context.fillPath()
    context.restoreGState()
    let screenBounds = CGRect(
        x: bounds.minX + bezel.screen.minX * scale,
        y: bounds.minY + (CGFloat(bezel.image.height) - bezel.screen.maxY) * scale,
        width: bezel.screen.width * scale, height: bezel.screen.height * scale
    )
    context.saveGState()
    context.clip(to: bounds, mask: bezel.mask)
    context.draw(screen, in: screenBounds)
    context.restoreGState()
    context.draw(bezel.image, in: bounds)
    context.textMatrix = .identity
    context.setShouldSmoothFonts(false)
    for (index, text) in heading.enumerated() {
        let textLine = line(text, headingFont)
        let ink = CTLineGetBoundsWithOptions(textLine, [.useGlyphPathBounds])
        context.textPosition = CGPoint(x: width / 2 - ink.midX,
                                       y: height * (index == 0 ? 0.895 : 0.833))
        CTLineDraw(textLine, context)
    }
    guard let result = context.makeImage() else {
        throw ArtworkError(description: "Cannot finish adapted screenshot")
    }
    return result
}
func resize(_ source: URL, _ destination: URL, _ width: Int, _ height: Int) throws {
    let image = try read(source)
    let difference = abs(Double(image.width) / Double(image.height) /
                         (Double(width) / Double(height)) - 1)
    guard difference < 0.001 else {
        throw ArtworkError(description: "Wrong master aspect ratio: \(source.path)")
    }
    let context = try canvas(width, height)
    context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))
    guard let result = context.makeImage() else {
        throw ArtworkError(description: "Cannot finish resized creative")
    }
    try write(result, destination)
}

do {
    let catalog = try JSONDecoder().decode(Catalog.self, from: Data(contentsOf: root.appendingPathComponent("catalog.json")))
    guard catalog.localizations.count == 2,
          catalog.localizations.allSatisfy({ $0.headings.count == 4 && $0.headings.allSatisfy { $0.count == 2 } }),
          let provider = CGDataProvider(url: URL(fileURLWithPath: "store/shared/fonts/Manrope.ttf") as CFURL),
          let graphicsFont = CGFont(provider) else {
        throw ArtworkError(description: "Expected RU/EN headings and Manrope font")
    }
    let backgrounds = try Dictionary(uniqueKeysWithValues: devices.dropFirst().map {
        ($0.id, try read(graphics.appendingPathComponent("sources/backgrounds/\($0.id).png")))
    })
    let bezels = try Dictionary(uniqueKeysWithValues: devices.dropFirst().map {
        ($0.id, try readBezel($0))
    })
    let copies = try JSONDecoder().decode([String: [String: String]].self, from: Data(
        contentsOf: graphics.appendingPathComponent("sources/screen-copy.json")
    ))
    let logo = try read(URL(fileURLWithPath: "assets/brand/icon.png"))
    for locale in catalog.localizations {
        let sources = graphics.appendingPathComponent("sources/\(locale.folder)")
        let panorama = try read(sources.appendingPathComponent("panorama.png"))
        guard panorama.width == 4824, panorama.height == 2622 else {
            throw ArtworkError(description: "Expected approved 4824 × 2622 panorama")
        }
        for device in devices {
            if onlyAdapted && device.id == "iphone" { continue }
            let headingFont = fittingFont(graphicsFont, device, catalog.localizations)
            for (index, name) in names.enumerated() {
                guard let card = panorama.cropping(to: CGRect(x: index * 1206, y: 0, width: 1206, height: 2622)) else {
                    throw ArtworkError(description: "Cannot extract scene: \(name)")
                }
                let image: CGImage
                if device.id == "iphone" {
                    image = card
                } else {
                    guard let copy = copies[locale.folder] else {
                        throw ArtworkError(description: "Missing screen copy: \(locale.folder)")
                    }
                    let screen = try marketingScreen(width: device.width, height: device.height,
                                                     scene: index, copy: copy, logo: logo,
                                                     avoidCamera: device.id == "iphone-duo-outer")
                    image = try adapt(screen, bezels[device.id]!, backgrounds[device.id]!,
                                      device, locale.headings[index], headingFont)
                }
                try write(image, graphics.appendingPathComponent("\(locale.folder)/screenshots/\(device.id)/\(name).png"))
            }
        }
        for (name, width, height) in onlyAdapted ? [] : [
            ("product-page-header", 3840, 1646), ("search-results", 1920, 1280),
        ] {
            try resize(sources.appendingPathComponent("\(name).png"),
                       graphics.appendingPathComponent("\(locale.folder)/\(name).png"), width, height)
        }
    }
    for (name, width, height) in onlyAdapted ? [] : [
        ("retention-message", 3840, 2160), ("subscription-promo", 1024, 1024),
    ] {
        try resize(graphics.appendingPathComponent("sources/shared/\(name).png"),
                   graphics.appendingPathComponent("shared/\(name).png"), width, height)
    }
    print(onlyAdapted ? "Exported 24 device-specific screenshots without archives"
          : "Exported 32 screenshots and 6 shared/localized creatives without archives")
} catch {
    FileHandle.standardError.write(Data("\(error)\n".utf8))
    exit(1)
}
