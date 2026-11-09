// Android marketing compositions adapted from the approved App Store series.
// Uses the application Inter font and Material Icons; no Apple UI font or symbols.
// These are artwork compositions, not captures of a running application.
import CoreGraphics
import CoreText
import Foundation

enum ArtworkAlignment { case left, center, right }

final class GooglePlayScreen {
    let context: CGContext
    let width: CGFloat
    let copy: [String: String]
    let logo: CGImage
    let avoidCamera: Bool
    let uiTypeface: CGFont
    let iconTypeface: CGFont
    let icons: [String: Int]
    let ink = color(0x101625)
    let muted = color(0x63738e)
    let green = color(0x159e7d)
    let coral = color(0xff5b78)

    init(context: CGContext, width: CGFloat, copy: [String: String], logo: CGImage,
         avoidCamera: Bool, uiTypeface: CGFont, iconTypeface: CGFont, icons: [String: Int]) {
        self.context = context
        self.width = width
        self.copy = copy
        self.logo = logo
        self.avoidCamera = avoidCamera
        self.uiTypeface = uiTypeface
        self.iconTypeface = iconTypeface
        self.icons = icons
    }

    func value(_ key: String) -> String { copy[key]! }

    func label(_ value: String, _ x: CGFloat, _ y: CGFloat,
               _ size: CGFloat = 20, bold: Bool = false,
               tint: CGColor? = nil, align: ArtworkAlignment = .left) {
        let raw = CTFontCreateWithGraphicsFont(uiTypeface, size, nil, nil)
        let descriptor = CTFontDescriptorCreateWithAttributes([
            kCTFontVariationAttribute: [NSNumber(value: 0x77676874): bold ? 700.0 : 400.0],
        ] as CFDictionary)
        let base = CTFontCreateCopyWithAttributes(raw, size, nil, descriptor)
        let attributed = NSAttributedString(string: value, attributes: [
            NSAttributedString.Key(kCTFontAttributeName as String): base,
            NSAttributedString.Key(kCTForegroundColorAttributeName as String): tint ?? ink,
        ])
        let line = CTLineCreateWithAttributedString(attributed)
        let length = CGFloat(CTLineGetTypographicBounds(line, nil, nil, nil))
        let origin = align == .center ? x - length / 2 : align == .right ? x - length : x
        context.textMatrix = CGAffineTransform(scaleX: 1, y: -1)
        context.textPosition = CGPoint(x: origin, y: y + CTFontGetAscent(base))
        CTLineDraw(line, context)
    }

    func panel(_ rect: CGRect, fill: CGColor = color(0xffffff),
               radius: CGFloat = 22, border: CGColor? = color(0xe2e7ee)) {
        let path = CGPath(roundedRect: rect, cornerWidth: radius,
                         cornerHeight: radius, transform: nil)
        context.addPath(path)
        context.setFillColor(fill)
        context.fillPath()
        if let border {
            context.addPath(path)
            context.setStrokeColor(border)
            context.setLineWidth(1)
            context.strokePath()
        }
    }

    func image(_ image: CGImage, _ rect: CGRect) {
        context.saveGState()
        context.translateBy(x: rect.minX, y: rect.maxY)
        context.scaleBy(x: 1, y: -1)
        context.draw(image, in: CGRect(origin: .zero, size: rect.size))
        context.restoreGState()
    }

    func symbol(_ name: String, _ x: CGFloat, _ y: CGFloat,
                _ size: CGFloat = 24, tint: CGColor? = nil) {
        guard let point = icons[name], let scalar = UnicodeScalar(UInt32(point)) else {
            preconditionFailure("Missing Material icon: \(name)")
        }
        let font = CTFontCreateWithGraphicsFont(iconTypeface, size, nil, nil)
        let line = CTLineCreateWithAttributedString(NSAttributedString(
            string: String(scalar), attributes: [
                NSAttributedString.Key(kCTFontAttributeName as String): font,
                NSAttributedString.Key(kCTForegroundColorAttributeName as String): tint ?? ink,
            ]))
        let inkBounds = CTLineGetBoundsWithOptions(line, [.useGlyphPathBounds])
        context.textMatrix = CGAffineTransform(scaleX: 1, y: -1)
        context.textPosition = CGPoint(x: x + size / 2 - inkBounds.midX,
                                       y: y + size / 2 + inkBounds.midY)
        CTLineDraw(line, context)
    }

    func statusBar() {
        label("01:39", 28, 16, 15, bold: true)
        symbol("cellularbars", width - 102, 18, 16)
        symbol("wifi", width - 77, 18, 16)
        symbol("battery.100percent", width - 49, 17, 22)
        panel(CGRect(x: width / 2 - 48, y: 988, width: 96, height: 4),
              fill: ink, radius: 2.5, border: nil)
    }

    func brand(premium: Bool = true) {
        image(logo, CGRect(x: 28, y: 66, width: 38, height: 38))
        label("Senfy", 77, 68, 28, bold: true)
        if premium {
            let x = width - (avoidCamera ? 266 : 164)
            panel(CGRect(x: x, y: 66, width: 136, height: 40),
                  fill: color(0xfff4e8), radius: 20, border: color(0xf7dfc5))
            symbol("diamond", x + 14, 76, 20, tint: color(0xf18133))
            label("Premium", x + 43, 76, 17, bold: true)
        }
    }

    func segments(_ words: [String], _ y: CGFloat, selected: Int = 0,
                  expense: Bool = false) {
        let x: CGFloat = 28
        let itemWidth = (width - 56) / CGFloat(words.count)
        panel(CGRect(x: x, y: y, width: width - 56, height: 42),
              fill: color(0xe5e9f0), radius: 20, border: nil)
        panel(CGRect(x: x + itemWidth * CGFloat(selected) + 2, y: y + 2,
                     width: itemWidth - 4, height: 38),
              fill: expense ? color(0xffe3e9) : color(0xffffff), radius: 18,
              border: expense ? color(0xffc4d1) : color(0xd8dfeb))
        for (index, word) in words.enumerated() {
            label(word, x + itemWidth * (CGFloat(index) + 0.5), y + 10, 18,
                  bold: index == selected,
                  tint: expense && index == selected ? coral : ink, align: .center)
        }
    }

    func period(_ y: CGFloat) {
        symbol("chevron.left", 44, y + 6, 18, tint: muted)
        label(value("period"), width / 2, y + 4, 20, bold: true, align: .center)
        symbol("chevron.right", width - 109, y + 6, 18, tint: muted)
        symbol("calendar", width - 59, y + 3, 26, tint: muted)
    }

    func navigation(_ selected: Int) {
        let names = ["overview", "history", "", "insights", "settings"]
        let symbols = ["square.grid.2x2", "doc.text", "plus", "chart.bar", "slider.horizontal.3"]
        panel(CGRect(x: 22, y: 892, width: width - 44, height: 77), radius: 30)
        let itemWidth = (width - 44) / 5
        for index in 0..<5 {
            let x = 22 + itemWidth * CGFloat(index)
            if index == selected {
                panel(CGRect(x: x + 5, y: 898, width: itemWidth - 10, height: 65),
                      fill: color(0xd8f3eb), radius: 26, border: nil)
            }
            if index == 2 {
                panel(CGRect(x: x + itemWidth / 2 - 28, y: 902, width: 56, height: 56),
                      radius: 28, border: color(0xe1e5eb))
                symbol(symbols[index], x + itemWidth / 2 - 16, 914, 32)
            } else {
                symbol(symbols[index], x + itemWidth / 2 - 12, 907, 24,
                       tint: index == selected ? green : ink)
                label(value(names[index]), x + itemWidth / 2, 940, 12,
                      bold: index == selected, align: .center)
            }
        }
    }

    func overview() {
        brand()
        segments([value("month"), value("year")], 128)
        period(190)
        panel(CGRect(x: 28, y: 244, width: width - 56, height: 214))
        label(value("remaining"), 50, 263, 18, tint: muted)
        symbol("wallet.bifold", width - 76, 266, 25, tint: muted)
        label(value("balance"), 50, 297, 44, bold: true)
        let expenseX = width * 0.54
        for (x, title, amount, icon, tint) in [
            (CGFloat(50), value("income"), value("incomeAmount"), "arrow.down.left", green),
            (expenseX, value("expenses"), value("expenseAmount"), "arrow.up.right", coral),
        ] {
            symbol(icon, x, 378, 20, tint: tint)
            label(title, x + 30, 377, 17, tint: muted)
            label(amount, x, 409, width < 550 ? 20 : 24, bold: true)
        }
        panel(CGRect(x: 28, y: 480, width: width - 56, height: 350))
        label(value("chartTitle"), 50, 501, 21, bold: true)
        let center = CGPoint(x: width / 2, y: 668)
        let radius: CGFloat = 107
        context.setLineWidth(27)
        context.setStrokeColor(coral)
        context.addArc(center: center, radius: radius, startAngle: -.pi / 2,
                       endAngle: 3 * .pi / 2, clockwise: false)
        context.strokePath()
        context.setStrokeColor(color(0x00cba4))
        context.addArc(center: center, radius: radius, startAngle: .pi,
                       endAngle: 3 * .pi / 2, clockwise: false)
        context.strokePath()
        label(value("totalSpent"), center.x, 625, 15, tint: muted, align: .center)
        label(value("expenseAmount"), center.x, 655, 26, bold: true, align: .center)
        label(value("categoriesCount"), center.x, 696, 15, tint: muted, align: .center)
        navigation(0)
    }

    func editor() {
        panel(CGRect(x: 28, y: 64, width: 44, height: 44), radius: 16)
        symbol("xmark", 40, 76, 20, tint: muted)
        label(value("newTransaction"), width / 2, 72, 24, bold: true, align: .center)
        let confirmX = width - (avoidCamera ? 174 : 72)
        panel(CGRect(x: confirmX, y: 64, width: 44, height: 44),
              radius: 16, border: color(0xb6dfd1))
        symbol("checkmark", confirmX + 12, 76, 20, tint: green)
        segments(["↗ " + value("expense"), "↙ " + value("income")], 136, expense: true)
        panel(CGRect(x: 28, y: 200, width: width - 56, height: 125))
        label(value("amount"), 50, 216, 17, tint: muted)
        label(value("amountValue"), 50, 249, 43, bold: true)
        panel(CGRect(x: width - 93, y: 247, width: 44, height: 44),
              fill: color(0xe9edf3), radius: 14, border: nil)
        label(value("currencySymbol"), width - 71, 252, 27, bold: true, align: .center)
        panel(CGRect(x: 28, y: 344, width: width - 56, height: 63))
        symbol("calendar", 48, 363, 24, tint: muted)
        label(value("date"), 85, 364, 18, bold: true)
        symbol("note.text.badge.plus", width / 2 + 8, 362, 25, tint: muted)
        label(value("addNote"), width / 2 + 46, 365, width < 550 ? 14 : 17, tint: muted)
        label(value("category"), 28, 433, 21, bold: true)
        label(value("allCategories") + " ›", width - 28, 437, 16, tint: green, align: .right)
        let gap: CGFloat = 12
        let tileWidth = (width - 56 - gap * 2) / 3
        let choices = [("groceries", "basket", color(0x15b678), color(0xe0f5ee)),
                       ("cafes", "cup.and.saucer", color(0xf28138), color(0xffefe3)),
                       ("transport", "bus", color(0x3285e8), color(0xe6f0ff))]
        for (index, choice) in choices.enumerated() {
            let x = 28 + CGFloat(index) * (tileWidth + gap)
            panel(CGRect(x: x, y: 478, width: tileWidth, height: 106),
                  fill: choice.3, radius: 18, border: choice.2.copy(alpha: 0.20))
            symbol(choice.1, x + tileWidth / 2 - 14, 493, 28, tint: choice.2)
            let caption = value(choice.0)
            if caption.count > 14 && tileWidth < 170 {
                let words = caption.split(separator: " ")
                let first = words.prefix(words.count / 2).joined(separator: " ")
                let second = words.dropFirst(words.count / 2).joined(separator: " ")
                label(first, x + tileWidth / 2, 533, 14, bold: true, align: .center)
                label(second, x + tileWidth / 2, 553, 14, bold: true, align: .center)
            } else {
                label(caption, x + tileWidth / 2, 543, 15, bold: true, align: .center)
            }
        }
        let keys = ["1", "2", "3", "4", "5", "6", "7", "8", "9", ",", "0", ""]
        for (index, key) in keys.enumerated() {
            let x = 28 + CGFloat(index % 3) * (tileWidth + gap)
            let y: CGFloat = 614 + CGFloat(index / 3) * 74
            panel(CGRect(x: x, y: y, width: tileWidth, height: 62),
                  fill: color(0xe5eaf1), radius: 15, border: nil)
            if key.isEmpty { symbol("delete.left", x + tileWidth / 2 - 15, y + 16, 30) }
            else { label(key, x + tileWidth / 2, y + 12, 31, bold: true, align: .center) }
        }
    }

    func history() {
        brand()
        label(value("historyTitle"), 28, 130, 31, bold: true)
        label(value("historySubtitle"), 28, 174, 17, tint: muted)
        segments([value("month"), value("year")], 215)
        period(277)
        panel(CGRect(x: 28, y: 330, width: width - 56, height: 51))
        symbol("magnifyingglass", 46, 345, 21, tint: muted)
        label(value("search"), 81, 346, 17, tint: muted)
        segments([value("all"), value("expenses"), value("income")], 395)
        panel(CGRect(x: 28, y: 453, width: width - 56, height: 55))
        symbol("square.grid.2x2", 47, 470, 21, tint: muted)
        label(value("allCategories"), 81, 468, 18, bold: true)
        symbol("chevron.down", width - 65, 473, 18)
        label(value("history"), 28, 533, 24, bold: true)
        label(value("transactionCount"), width - 28, 539, 17, tint: muted, align: .right)
        label(value("fullDate"), 28, 576, 17, tint: muted)
        for (index, row) in [("shopping", "shoppingAmount", "bag", coral),
                             ("salary", "salaryAmount", "briefcase", green)].enumerated() {
            let y: CGFloat = 615 + CGFloat(index) * 89
            panel(CGRect(x: 28, y: y, width: width - 56, height: 78), radius: 20)
            panel(CGRect(x: 42, y: y + 13, width: 49, height: 49),
                  fill: row.3.copy(alpha: 0.11)!, radius: 16, border: nil)
            symbol(row.2, 54, y + 25, 25, tint: row.3)
            label(value(row.0), 109, y + 14, 21, bold: true)
            label(value("date"), 109, y + 44, 16, tint: muted)
            label(value(row.1), width - 47, y + 26, 22, bold: true,
                  tint: index == 0 ? ink : green, align: .right)
        }
        navigation(1)
    }

    func settings() {
        brand(premium: false)
        label(value("settings"), 28, 130, 31, bold: true)
        label(value("settingsSubtitle"), 28, 174, 17, tint: muted)
        panel(CGRect(x: 28, y: 218, width: width - 56, height: 94),
              fill: color(0xfff5eb), border: color(0xf6d7b8))
        symbol("diamond", 51, 248, 33, tint: color(0xf18133))
        label("Senfy Premium", 108, copy["premiumSubtitle"] == nil ? 250 : 237, 25, bold: true)
        if let subtitle = copy["premiumSubtitle"] { label(subtitle, 108, 273, 16, tint: muted) }
        symbol("chevron.right", width - 64, 253, 22, tint: color(0xf18133))
        var rows = [("languageLabel", "languageValue", "globe"),
                    ("currencyLabel", "currencyValue", "dollarsign.circle"),
                    ("appearanceLabel", "appearanceValue", "gearshape"),
                    ("categoriesLabel", "categoriesValue", "square.grid.2x2")]
        if copy["dataLabel"] != nil { rows.append(("dataLabel", "", "externaldrive")) }
        for (index, row) in rows.enumerated() {
            let y: CGFloat = 335 + CGFloat(index) * 110
            panel(CGRect(x: 28, y: y, width: width - 56, height: 95))
            panel(CGRect(x: 44, y: y + 22, width: 51, height: 51),
                  fill: color(0xe0f5ee), radius: 16, border: nil)
            symbol(row.2, 56, y + 34, 27, tint: green)
            label(value(row.0), 114, y + (row.1.isEmpty ? 32 : 16),
                  row.1.isEmpty ? 23 : 17, bold: row.1.isEmpty,
                  tint: row.1.isEmpty ? ink : muted)
            if !row.1.isEmpty { label(value(row.1), 114, y + 47, width < 550 ? 20 : 23, bold: true) }
            symbol("chevron.right", width - 63, y + 38, 20, tint: muted)
        }
        navigation(4)
    }
}

func color(_ hex: Int) -> CGColor {
    CGColor(srgbRed: CGFloat((hex >> 16) & 255) / 255,
            green: CGFloat((hex >> 8) & 255) / 255,
            blue: CGFloat(hex & 255) / 255, alpha: 1)
}

func googlePlayScreen(width: Int, height: Int, scene: Int,
                     copy: [String: String], logo: CGImage,
                     avoidCamera: Bool, uiTypeface: CGFont, iconTypeface: CGFont,
                     icons: [String: Int]) throws -> CGImage {
    let context = try canvas(width, height)
    let scale = CGFloat(height) / 1000
    context.translateBy(x: 0, y: CGFloat(height))
    context.scaleBy(x: scale, y: -scale)
    let logicalWidth = CGFloat(width) / scale
    let colors = [color(0xf4f6fb), color(0xeaf0f6)] as CFArray
    let gradient = CGGradient(colorsSpace: CGColorSpace(name: CGColorSpace.sRGB),
                              colors: colors, locations: [0, 1])!
    context.drawLinearGradient(gradient, start: .zero,
                               end: CGPoint(x: logicalWidth, y: 1000), options: [])
    let ui = GooglePlayScreen(context: context, width: logicalWidth, copy: copy,
                             logo: logo, avoidCamera: avoidCamera, uiTypeface: uiTypeface,
                             iconTypeface: iconTypeface, icons: icons)
    ui.statusBar()
    switch scene {
    case 0: ui.overview()
    case 1: ui.editor()
    case 2: ui.history()
    case 3: ui.settings()
    default: throw ArtworkError(description: "Unknown marketing scene")
    }
    guard let image = context.makeImage() else {
        throw ArtworkError(description: "Cannot render marketing screen")
    }
    return image
}
