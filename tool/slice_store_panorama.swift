// Exact, non-overlapping quarter crops of a resized store panorama.
// Run through tool/export_store_artwork.sh or pass a PNG and output folder.
import CoreGraphics
import Darwin
import Foundation
import ImageIO
import UniformTypeIdentifiers

struct ExportError: Error, CustomStringConvertible {
    let description: String
}

func exportCards() throws {
    let arguments = CommandLine.arguments
    guard arguments.count == 3 || arguments.count == 4 else {
        throw ExportError(
            description: "Usage: slice_store_panorama.swift panorama.png output-directory [card-height]"
        )
    }

    let sourceURL = URL(fileURLWithPath: arguments[1])
    let destinationURL = URL(fileURLWithPath: arguments[2], isDirectory: true)
    guard let source = CGImageSourceCreateWithURL(sourceURL as CFURL, nil),
          let panorama = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
        throw ExportError(description: "Cannot read panorama: \(sourceURL.path)")
    }
    guard panorama.width % 4 == 0 else {
        throw ExportError(description: "Panorama width must be divisible by four")
    }

    let cardHeight: Int
    if arguments.count == 4 {
        guard let requestedHeight = Int(arguments[3]),
              requestedHeight > 0,
              requestedHeight <= panorama.height else {
            throw ExportError(description: "Card height must fit within the panorama")
        }
        cardHeight = requestedHeight
    } else {
        cardHeight = panorama.height
    }

    try FileManager.default.createDirectory(
        at: destinationURL, withIntermediateDirectories: true
    )
    let width = panorama.width / 4
    let originY = (panorama.height - cardHeight) / 2
    let names = ["01-overview", "02-new-expense", "03-history", "04-settings"]

    for (index, name) in names.enumerated() {
        let bounds = CGRect(
            x: index * width, y: originY, width: width, height: cardHeight
        )
        guard let card = panorama.cropping(to: bounds) else {
            throw ExportError(description: "Cannot crop card \(index + 1)")
        }

        let outputURL = destinationURL.appendingPathComponent(name + ".png")
        guard let output = CGImageDestinationCreateWithURL(
            outputURL as CFURL, UTType.png.identifier as CFString, 1, nil
        ) else {
            throw ExportError(description: "Cannot write image: \(outputURL.path)")
        }
        CGImageDestinationAddImage(output, card, nil)
        guard CGImageDestinationFinalize(output) else {
            throw ExportError(description: "Cannot finish image: \(outputURL.path)")
        }
    }
}

do {
    try exportCards()
} catch {
    FileHandle.standardError.write(Data("\(error)\n".utf8))
    exit(1)
}
