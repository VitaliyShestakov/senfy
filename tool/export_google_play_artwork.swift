// Native artwork rendering only. Does not start Flutter, devices or simulators.
import CoreGraphics
import CoreText
import Darwin
import Foundation
import ImageIO
import UniformTypeIdentifiers

struct ArtworkError: Error, CustomStringConvertible { let description: String }
struct GoogleCopy: Decodable { let localizations: [GoogleLocale] }
struct GoogleLocale: Decodable {
    let folder: String
    let label: String
    let headings: [[String]]
    let screen: [String: String]
    let feature_subtitle: String
}
struct IconMap: Decodable { let glyphs: [String: Int] }
struct AndroidDevice {
    let id: String
    let width: Int
    let height: Int
    let bodyWidth: CGFloat
    let bodyHeight: CGFloat
    let screen: CGRect
    let radius: CGFloat
    let screenRadius: CGFloat
    let phone: Bool
}
let devices = [
    AndroidDevice(id: "phone", width: 1080, height: 1920,
                  bodyWidth: 1100, bodyHeight: 2220,
                  screen: CGRect(x: 32, y: 38, width: 1036, height: 2144),
                  radius: 115, screenRadius: 88, phone: true),
    AndroidDevice(id: "tablet-7", width: 1080, height: 1920,
                  bodyWidth: 1360, bodyHeight: 2100,
                  screen: CGRect(x: 70, y: 74, width: 1220, height: 1952),
                  radius: 85, screenRadius: 38, phone: false),
    AndroidDevice(id: "tablet-10", width: 2160, height: 3840,
                  bodyWidth: 1760, bodyHeight: 2680,
                  screen: CGRect(x: 80, y: 60, width: 1600, height: 2560),
                  radius: 100, screenRadius: 45, phone: false),
]
let scenes = ["01-overview", "02-new-expense", "03-history", "04-settings"]
let files = FileManager.default
let graphics = URL(fileURLWithPath: "store/google_play/graphics")
let sources = graphics.appendingPathComponent("sources")

func read(_ url: URL) throws -> CGImage {
    guard let source = CGImageSourceCreateWithURL(url as CFURL, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
        throw ArtworkError(description: "Cannot read image: \(url.path)")
    }
    return image
}
func canvas(_ width: Int, _ height: Int, alpha: Bool = false) throws -> CGContext {
    guard let context = CGContext(data: nil, width: width, height: height,
                                  bitsPerComponent: 8, bytesPerRow: width * 4,
                                  space: CGColorSpace(name: CGColorSpace.sRGB)!,
                                  bitmapInfo: (alpha ? CGImageAlphaInfo.premultipliedLast
                                    : CGImageAlphaInfo.noneSkipLast).rawValue
                                    | CGBitmapInfo.byteOrder32Big.rawValue) else {
        throw ArtworkError(description: "Cannot create artwork canvas")
    }
    context.interpolationQuality = .high
    return context
}
func write(_ image: CGImage, _ path: String) throws {
    let url = graphics.appendingPathComponent(path)
    try files.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    guard let destination = CGImageDestinationCreateWithURL(url as CFURL,
        UTType.png.identifier as CFString, 1, nil) else {
        throw ArtworkError(description: "Cannot create PNG: \(path)")
    }
    CGImageDestinationAddImage(destination, image, nil)
    guard CGImageDestinationFinalize(destination) else {
        throw ArtworkError(description: "Cannot finish PNG: \(path)")
    }
}
func typeface(_ filename: String) throws -> CGFont {
    guard let provider = CGDataProvider(url: sources.appendingPathComponent("fonts/\(filename)") as CFURL),
          let font = CGFont(provider) else {
        throw ArtworkError(description: "Cannot read typeface: \(filename)")
    }
    return font
}
func displayFont(_ typeface: CGFont, _ size: CGFloat, weight: Double = 700) -> CTFont {
    let base = CTFontCreateWithGraphicsFont(typeface, size, nil, nil)
    let descriptor = CTFontDescriptorCreateWithAttributes([
        kCTFontVariationAttribute: [NSNumber(value: 0x77676874): weight],
    ] as CFDictionary)
    return CTFontCreateCopyWithAttributes(base, size, nil, descriptor)
}
func line(_ text: String, _ font: CTFont, tint: CGColor = color(0xf5faf7)) -> CTLine {
    CTLineCreateWithAttributedString(NSAttributedString(string: text, attributes: [
        NSAttributedString.Key(kCTFontAttributeName as String): font,
        NSAttributedString.Key(kCTForegroundColorAttributeName as String): tint,
    ]))
}
func headingFont(_ face: CGFont, _ width: Int, _ locales: [GoogleLocale]) -> CTFont {
    var size = CGFloat(width) * 0.09
    while size > 24 {
        let font = displayFont(face, size)
        if locales.allSatisfy({ $0.headings.flatMap { $0 }.allSatisfy {
            CTLineGetBoundsWithOptions(line($0, font), [.useGlyphPathBounds]).width <= CGFloat(width) * 0.87
        }}) { return font }
        size -= 1
    }
    return displayFont(face, size)
}
func rounded(_ context: CGContext, _ rect: CGRect, _ radius: CGFloat,
             fill: CGColor, stroke: CGColor? = nil, lineWidth: CGFloat = 1) {
    let path = CGPath(roundedRect: rect, cornerWidth: radius, cornerHeight: radius, transform: nil)
    context.addPath(path)
    context.setFillColor(fill)
    context.fillPath()
    if let stroke {
        context.addPath(path); context.setStrokeColor(stroke)
        context.setLineWidth(lineWidth); context.strokePath()
    }
}
func drawDevice(_ context: CGContext, _ device: AndroidDevice, _ screen: CGImage,
                _ bounds: CGRect, shadow: Bool = true) {
    let scale = bounds.height / device.bodyHeight
    context.saveGState()
    context.translateBy(x: bounds.minX, y: bounds.minY)
    context.scaleBy(x: scale, y: scale)
    let body = CGRect(x: 0, y: 0, width: device.bodyWidth, height: device.bodyHeight)
    if shadow {
        context.setShadow(offset: CGSize(width: 0, height: -18), blur: 38,
                          color: CGColor(srgbRed: 0, green: 0.10, blue: 0.07, alpha: 0.38))
    }
    rounded(context, body, device.radius, fill: color(0x121c20), stroke: color(0x667a7d), lineWidth: 5)
    context.setShadow(offset: .zero, blur: 0, color: nil)
    rounded(context, body.insetBy(dx: 7, dy: 7), device.radius - 5,
            fill: color(0x080d10), stroke: color(0x37464a), lineWidth: 3)
    // Android power and volume keys are part of the native vector frame.
    rounded(context, CGRect(x: device.bodyWidth - 1, y: device.bodyHeight * 0.67,
                            width: 9, height: device.bodyHeight * 0.065),
            4, fill: color(0x4b5e62))
    rounded(context, CGRect(x: device.bodyWidth - 1, y: device.bodyHeight * 0.52,
                            width: 9, height: device.bodyHeight * 0.10),
            4, fill: color(0x35464a))
    let rect = CGRect(x: device.screen.minX,
                      y: device.bodyHeight - device.screen.maxY,
                      width: device.screen.width, height: device.screen.height)
    context.saveGState()
    context.addPath(CGPath(roundedRect: rect, cornerWidth: device.screenRadius,
                          cornerHeight: device.screenRadius, transform: nil))
    context.clip()
    context.draw(screen, in: rect)
    context.restoreGState()
    // Center punch-hole for the phone; the tablets use a bezel-mounted camera.
    let diameter: CGFloat = device.phone ? 29 : 15
    let cameraY = device.phone ? device.bodyHeight - device.screen.minY - 48
                              : device.bodyHeight - device.screen.minY / 2
    let camera = CGRect(x: device.bodyWidth / 2 - diameter / 2,
                        y: cameraY - diameter / 2, width: diameter, height: diameter)
    context.setFillColor(color(0x080c12)); context.fillEllipse(in: camera)
    context.setFillColor(color(0x293d51)); context.fillEllipse(in: camera.insetBy(dx: diameter * 0.31, dy: diameter * 0.31))
    context.restoreGState()
}
func screenshot(_ screen: CGImage, _ background: CGImage, _ device: AndroidDevice,
                _ heading: [String], _ font: CTFont) throws -> CGImage {
    let context = try canvas(device.width, device.height)
    let width = CGFloat(device.width), height = CGFloat(device.height)
    context.draw(background, in: CGRect(x: 0, y: 0, width: width, height: height))
    let scale = min(height * 0.70 / device.bodyHeight, width * 0.84 / device.bodyWidth)
    let bounds = CGRect(x: (width - device.bodyWidth * scale) / 2, y: height * 0.04,
                        width: device.bodyWidth * scale, height: device.bodyHeight * scale)
    drawDevice(context, device, screen, bounds)
    context.textMatrix = .identity
    for (index, text) in heading.enumerated() {
        let textLine = line(text, font)
        let ink = CTLineGetBoundsWithOptions(textLine, [.useGlyphPathBounds])
        context.textPosition = CGPoint(x: width / 2 - ink.midX,
                                       y: height * (index == 0 ? 0.895 : 0.831))
        CTLineDraw(textLine, context)
    }
    return context.makeImage()!
}
func feature(_ locale: GoogleLocale, _ screen: CGImage, _ background: CGImage,
             _ face: CGFont) throws -> CGImage {
    let context = try canvas(1024, 500)
    context.draw(background, in: CGRect(x: 0, y: 0, width: 1024, height: 500))
    context.textMatrix = .identity
    // The small wordmark supports the proposition without repeating a large icon.
    context.textPosition = CGPoint(x: 58, y: 401)
    CTLineDraw(line("Senfy", displayFont(face, 25)), context)
    var size: CGFloat = 52
    while locale.headings[0].contains(where: {
        CTLineGetBoundsWithOptions(line($0, displayFont(face, size)), [.useGlyphPathBounds]).width > 486
    }) { size -= 1 }
    for (index, text) in locale.headings[0].enumerated() {
        context.textPosition = CGPoint(x: 56, y: 291 - CGFloat(index) * 65)
        CTLineDraw(line(text, displayFont(face, size)), context)
    }
    context.textPosition = CGPoint(x: 58, y: 159)
    CTLineDraw(line(locale.feature_subtitle, displayFont(face, 19, weight: 500),
                    tint: color(0xd1eee3)), context)
    let tablet = devices[2]
    let height: CGFloat = 409
    let width = height * tablet.bodyWidth / tablet.bodyHeight
    drawDevice(context, tablet, screen, CGRect(x: 675 - width / 2 + 80, y: 43,
                                              width: width, height: height))
    return context.makeImage()!
}

do {
    let copy = try JSONDecoder().decode(GoogleCopy.self, from: Data(contentsOf: sources.appendingPathComponent("copy.json")))
    let icons = try JSONDecoder().decode(IconMap.self, from: Data(contentsOf: sources.appendingPathComponent("material-icons.json"))).glyphs
    let uiTypeface = try typeface("Inter.ttf")
    let iconTypeface = try typeface("MaterialIcons.otf")
    let face = try typeface("Manrope.ttf")
    let logo = try read(sources.appendingPathComponent("icon-master.png"))
    let background = try read(sources.appendingPathComponent("backgrounds/portrait.png"))
    let wide = try read(sources.appendingPathComponent("backgrounds/feature.png"))
    guard copy.localizations.map({ $0.folder }) == ["ru-RU", "en-US"] else {
        throw ArtworkError(description: "Expected the approved RU/EN artwork copy")
    }
    let icon = try canvas(512, 512, alpha: true)
    icon.draw(logo, in: CGRect(x: 0, y: 0, width: 512, height: 512))
    try write(icon.makeImage()!, "shared/app-icon.png")
    for locale in copy.localizations {
        for device in devices {
            let font = headingFont(face, device.width, copy.localizations)
            for (index, scene) in scenes.enumerated() {
                let screen = try googlePlayScreen(
                    width: Int(device.screen.width), height: Int(device.screen.height),
                    scene: index, copy: locale.screen, logo: logo, avoidCamera: false,
                    uiTypeface: uiTypeface, iconTypeface: iconTypeface, icons: icons
                )
                try write(screenshot(screen, background, device, locale.headings[index], font),
                          "\(locale.folder)/\(device.id)/\(scene).png")
                if device.id == "tablet-10" && index == 0 {
                    try write(feature(locale, screen, wide, face), "\(locale.folder)/feature-graphic.png")
                }
            }
        }
    }
    print("Exported 24 Android screenshots, two localized feature graphics and one shared icon")
} catch {
    FileHandle.standardError.write(Data("\(error)\n".utf8))
    exit(1)
}
