// Deterministic raster export of assets/brand/icon.svg. No external design service.
// Run: swift -module-cache-path /private/tmp/cashify-swift-cache tool/render_brand.swift
import AppKit
import CoreGraphics
import Foundation

let size = 1024
let srgb = CGColorSpace(name: CGColorSpace.sRGB)!
func color(_ r: Double, _ g: Double, _ b: Double) -> CGColor { CGColor(colorSpace: srgb, components: [r/255, g/255, b/255, 1])! }
let brand = color(35,141,116)
let light = color(119,213,185)
let white = color(255,255,255)
func render(_ filename: String, background: CGColor?, stroke: CGColor) throws {
    let context = CGContext(data: nil, width: size, height: size, bitsPerComponent: 8, bytesPerRow: size*4,
      space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    context.clear(CGRect(x: 0, y: 0, width: size, height: size))
    if let background = background {
      context.setFillColor(background); context.fill(CGRect(x: 0, y: 0, width: size, height: size))
    }
    context.translateBy(x: 0, y: CGFloat(size)); context.scaleBy(x: 1, y: -1)
    context.setStrokeColor(stroke); context.setLineWidth(80); context.setLineCap(.round)
    for (start,end) in [(-90.0,40.0),(70.0,170.0),(200.0,240.0)] {
      context.beginPath(); context.addArc(center: CGPoint(x: 512, y: 512), radius: 240,
        startAngle: start * .pi / 180, endAngle: end * .pi / 180, clockwise: false); context.strokePath()
    }
    let representation = NSBitmapImageRep(cgImage: context.makeImage()!)
    try representation.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: "assets/brand/\(filename)"), options: .atomic)
}
try render("icon.png", background: brand, stroke: white)
try render("foreground.png", background: nil, stroke: white)
try render("monochrome.png", background: nil, stroke: white)
try render("mark.png", background: nil, stroke: brand)
try render("mark-dark.png", background: nil, stroke: light)
