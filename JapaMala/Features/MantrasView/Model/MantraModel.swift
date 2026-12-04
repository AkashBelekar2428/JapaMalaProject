//
//  MantraModel.swift
//  JapaMala
//
//  Created by Akash Belekar on 24/11/26.
//

//MARK: Every mantra has its own unique ID, title, description, and saved/selected status.

import Foundation
import SwiftData

@Model
final class Mantra {
    
    @Attribute(.unique)
    var id: UUID
    
    var title: String
    var subtitle: String
    var createdAt: Date
    
    init(
        id: UUID = UUID(),
        title: String,
        subtitle: String,
        createdAt: Date = .now
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.createdAt = createdAt
    }
}

// Used to display both predefined and custom mantras.
struct MantraItem: Identifiable, Equatable {
    
    let id: UUID
    let title: String
    let subtitle: String
    let isCustom: Bool
    
    init(
        id: UUID = UUID(),
        title: String,
        subtitle: String,
        isCustom: Bool = false
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.isCustom = isCustom
    }
    
    init(mantra: Mantra) {
        self.id = mantra.id
        self.title = mantra.title
        self.subtitle = mantra.subtitle
        self.isCustom = true
    }
}
