//
//  Font.swift
//  JapaMala
//
//  Created by Akash Belekar on 27/11/26.
//


import SwiftUI

enum AppFont {

    // MARK: - Lora

    static func lora(
        _ size: CGFloat,
        weight: Font.Weight = .regular
    ) -> Font {

        let fontName: String

        switch weight {
        case .medium:
            fontName = "Lora-Medium"
        case .semibold:
            fontName = "Lora-SemiBold"
        case .bold:
            fontName = "Lora-Bold"
        default:
            fontName = "Lora-Regular"
        }

        return .custom(
            fontName,
            size: size,
            relativeTo: .body
        )
    }

    // MARK: - Typography Styles

    static let largeTitle = lora(34)
    static let title = lora(28)
    static let heading = lora(25)
    static let subheading = lora(21)
    static let body = lora(18)
    static let caption = lora(14)
}
