//
//  MantraViewModel.swift
//  JapaMala
//
//  Created by Akash Belekar on 24/11/26.
//

//MARK: This is the most important file. It controls adding, selecting, saving and deleting mantras.

import Foundation
import SwiftUI
import SwiftData
import Combine

@MainActor
final class MantraViewModel: ObservableObject {
    
    @Published var mantras: [Mantra] = []
    
    private let storageKey = "savedMantras"
    private let migrationKey = "customMantrasMigrated"
    
    // MARK: - Legacy model for migration
    
    private struct LegacyMantra: Codable {
        let id: UUID
        let title: String
        let subtitle: String
        let isSaved: Bool
        let isCustom: Bool
    }
    
    // MARK: - Load Mantras
    
    func loadMantras(context: ModelContext) {
        
        migrateOldMantrasIfNeeded(context: context)
        
        let descriptor = FetchDescriptor<Mantra>(
            sortBy: [
                SortDescriptor(\.createdAt, order: .reverse)
            ]
        )
        
        do {
            mantras = try context.fetch(descriptor)
        } catch {
            print("Failed to load mantras: \(error)")
        }
    }
    
    // MARK: - Add Custom Mantra
    
    func addMantra(
        title: String,
        subtitle: String,
        context: ModelContext
    ) {
        
        let cleanTitle = title.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        let cleanSubtitle = subtitle.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        guard !cleanTitle.isEmpty else { return }
        
        let newMantra = Mantra(
            title: cleanTitle,
            subtitle: cleanSubtitle.isEmpty
            ? "Your personal mantra."
            : cleanSubtitle
        )
        
        context.insert(newMantra)
        
        save(context: context)
        loadMantras(context: context)
    }
    
    // MARK: - Delete Custom Mantra
    
    func deleteMantra(
        _ mantra: MantraItem,
        context: ModelContext
    ) {
        
        guard mantra.isCustom else { return }
        
        guard let existingMantra = mantras.first(
            where: { $0.id == mantra.id }
        ) else { return }
        
        context.delete(existingMantra)
        
        save(context: context)
        loadMantras(context: context)
    }
    
    // MARK: - Save Context
    
    private func save(context: ModelContext) {
        
        do {
            try context.save()
        } catch {
            print("Failed to save mantra: \(error)")
        }
    }
    
    // MARK: - Migrate Existing UserDefaults Mantras
    
    private func migrateOldMantrasIfNeeded(
        context: ModelContext
    ) {
        
        let defaults = UserDefaults.standard
        
        guard !defaults.bool(forKey: migrationKey) else {
            return
        }
        
        defer {
            // Mark migration only after successful completion.
        }
        
        guard let data = defaults.data(forKey: storageKey) else {
            defaults.set(true, forKey: migrationKey)
            return
        }
        
        do {
            let oldMantras = try JSONDecoder().decode(
                [LegacyMantra].self,
                from: data
            )
            
            for oldMantra in oldMantras where oldMantra.isCustom {
                
                let alreadyExists = mantras.contains {
                    $0.id == oldMantra.id
                }
                
                guard !alreadyExists else { continue }
                
                let migratedMantra = Mantra(
                    id: oldMantra.id,
                    title: oldMantra.title,
                    subtitle: oldMantra.subtitle
                )
                
                context.insert(migratedMantra)
            }
            
            try context.save()
            
            defaults.set(true, forKey: migrationKey)
            
        } catch {
            print("Mantra migration failed: \(error)")
        }
    }
    
    // MARK: - My Mantras
    
    var myMantras: [MantraItem] {
        mantras.map { MantraItem(mantra: $0) }
    }
}
