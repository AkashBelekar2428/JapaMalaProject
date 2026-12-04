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
    
    static func inter(
        _ size: CGFloat,
        weight: Font.Weight = .regular
    ) -> Font {
        
        let fontName: String
        
        switch weight {
        case .medium:
            fontName = "Inter_24pt-Medium"
        case .semibold:
            fontName = "Inter_24pt-SemiBold"
        case .bold:
            fontName = "Inter_18pt-Bold"
        default:
            fontName = "Inter_18pt-Regular"
        }
        
        return .custom(
            fontName,
            size: size,
            relativeTo: .body
        )
    }
}
