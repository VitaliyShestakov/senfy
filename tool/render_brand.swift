// Deterministic raster export of the Senfy geometry in assets/brand/icon.svg.
// Run: swift -module-cache-path /private/tmp/senfy-swift-cache tool/render_brand.swift
import AppKit
import CoreGraphics
import Foundation

let size = 1024
let srgb = CGColorSpace(name: CGColorSpace.sRGB)!

func color(_ red: CGFloat, _ green: CGFloat, _ blue: CGFloat) -> CGColor {
    CGColor(colorSpace: srgb, components: [red / 255, green / 255, blue / 255, 1])!
}

let brand = color(35, 141, 116)
let light = color(119, 213, 185)
let white = color(255, 255, 255)
let document = try XMLDocument(contentsOf: URL(fileURLWithPath: "assets/brand/icon.svg"))
let group = document.rootElement()!.elements(forName: "g").first!
let tokenPattern = try NSRegularExpression(pattern: "[A-Za-z]|-?[0-9]+(?:\\.[0-9]+)?")

func path(from source: String) -> CGPath {
    let range = NSRange(source.startIndex..., in: source)
    let tokens = tokenPattern.matches(in: source, range: range).map {
        String(source[Range($0.range, in: source)!])
    }
    let result = CGMutablePath()
    var index = 0

    func number() -> CGFloat {
        defer { index += 1 }
        return CGFloat(Double(tokens[index])!)
    }

    func point() -> CGPoint {
        let x = number()
        let y = number()
        return CGPoint(x: x, y: y)
    }

    while index < tokens.count {
        let command = tokens[index]
        index += 1
        switch command {
        case "M": result.move(to: point())
        case "L": result.addLine(to: point())
        case "H": result.addLine(to: CGPoint(x: number(), y: result.currentPoint.y))
        case "V": result.addLine(to: CGPoint(x: result.currentPoint.x, y: number()))
        case "C":
            let first = point()
            let second = point()
            result.addCurve(to: point(), control1: first, control2: second)
        case "Z": result.closeSubpath()
        default: fatalError("Unsupported SVG path command: \(command)")
        }
    }
    return result
}

let paths = group.elements(forName: "path").map {
    path(from: $0.attribute(forName: "d")!.stringValue!)
}
let transformSource = group.attribute(forName: "transform")!.stringValue!
let transformNumbers = transformSource
    .components(separatedBy: CharacterSet(charactersIn: "0123456789.-").inverted)
    .compactMap { Double($0) }
precondition(transformNumbers.count == 3, "Expected translate(x y) scale(s)")

func render(_ filename: String, background: CGColor?, foreground: CGColor) throws {
    let context = CGContext(
        data: nil, width: size, height: size, bitsPerComponent: 8,
        bytesPerRow: size * 4, space: srgb,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    )!
    let bounds = CGRect(x: 0, y: 0, width: size, height: size)
    context.clear(bounds)
    if let background {
        context.setFillColor(background)
        context.fill(bounds)
    }
    context.translateBy(x: 0, y: CGFloat(size))
    context.scaleBy(x: 1, y: -1)
    context.translateBy(x: transformNumbers[0], y: transformNumbers[1])
    context.scaleBy(x: transformNumbers[2], y: transformNumbers[2])
    context.setFillColor(foreground)
    for path in paths {
        context.addPath(path)
        context.fillPath()
    }
    let representation = NSBitmapImageRep(cgImage: context.makeImage()!)
    try representation.representation(using: .png, properties: [:])!.write(
        to: URL(fileURLWithPath: "assets/brand/\(filename)"), options: .atomic
    )
}

try render("icon.png", background: brand, foreground: white)
try render("foreground.png", background: nil, foreground: white)
try render("monochrome.png", background: nil, foreground: white)
try render("mark.png", background: nil, foreground: brand)
try render("mark-dark.png", background: nil, foreground: light)
