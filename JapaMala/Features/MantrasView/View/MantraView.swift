//
//  MantraView.swift
//  JapaMala
//
//  Created by Akash Belekar on 24/11/26.
//

import SwiftUI
import SwiftData

struct MantraView: View {
    
    // MARK: - Properties
    
    let onBeginChant: (String) -> Void
    
    @Environment(\.modelContext) private var modelContext
    
    @StateObject private var viewModel = MantraViewModel()
    
    @State private var showAddMantra = false
    @State private var searchText = ""
    @State private var selectedMantraID: UUID?
    
    // MARK: - Daily Mantras
    
    private let dailyMantras: [MantraItem] = [
        
        MantraItem(
            title: "ॐ नमः शिवाय",
            subtitle: "A bow to Lord Shiva."
        ),
        
        MantraItem(
            title: "ॐ हनुमते नमः",
            subtitle: "A prayer to Lord Hanuman."
        ),
        
        MantraItem(
            title: "ॐ गं गणपतये नमः",
            subtitle: "For wisdom and new beginnings."
        ),
        
        MantraItem(
            title: "ॐ नमो भगवते वासुदेवाय",
            subtitle: "A prayer to Lord Vishnu."
        ),
        
        MantraItem(
            title: "ॐ श्रीं महालक्ष्म्यै नमः",
            subtitle: "A prayer to Goddess Lakshmi."
        ),
        
        MantraItem(
            title: "ॐ शं शनैश्चराय नमः",
            subtitle: "A prayer to Lord Shani."
        ),
        
        MantraItem(
            title: "ॐ सूर्याय नमः",
            subtitle: "A prayer to the Sun God."
        )
    ]
    
    // MARK: - Search
    
    private func filteredMantras(
        _ mantras: [MantraItem]
    ) -> [MantraItem] {
        
        let query = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        guard !query.isEmpty else {
            return mantras
        }
        
        return mantras.filter {
            $0.title.localizedCaseInsensitiveContains(query) ||
            $0.subtitle.localizedCaseInsensitiveContains(query)
        }
    }
    
    private var filteredDailyMantras: [MantraItem] {
        filteredMantras(dailyMantras)
    }
    
    private var filteredCustomMantras: [MantraItem] {
        filteredMantras(viewModel.myMantras)
    }
    
    // MARK: - Search Bar
    
    private var searchBar: some View {
        
        HStack(spacing: 12) {
            
            Image(systemName: "magnifyingglass")
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(AppColors.primary)
            
            TextField("Search mantras...", text: $searchText)
                .font(AppFont.inter(16, weight: .semibold))
                .foregroundStyle(AppColors.primaryText)
                .autocorrectionDisabled()
            
            if !searchText.isEmpty {
                
                Button {
                    searchText = ""
                } label: {
                    
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(AppColors.secondaryText)
                }
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 17)
        .malaGlass(in: RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    AppColors.border.opacity(0.5),
                    lineWidth: 1
                )
        }
    }
    
    // MARK: - Header
    
    private var header: some View {
        
        VStack(alignment: .leading, spacing: 15) {
            
            Text("YOUR PERSONAL PRACTICE")
                .font(AppFont.inter(12, weight: .semibold))
                .foregroundStyle(AppColors.accent)
            
            Text("Mantra Library")
                .font(AppFont.lora(30, weight: .regular))
                .foregroundStyle(AppColors.primaryText)
            
            Text("Choose a mantra and return to yourself.")
                .font(AppFont.inter(16, weight: .regular))
                .foregroundStyle(AppColors.secondaryText)
        }
        .padding(.top, 30)
    }
    
    // MARK: - Section Header
    
    private func sectionHeader(
        title: String,
        subtitle: String
    ) -> some View {
        
        VStack(alignment: .leading, spacing: 5) {
            
            Text(title)
                .font(AppFont.inter(26, weight: .semibold))
                .foregroundStyle(AppColors.primaryText)
            
            Text(subtitle)
                .font(AppFont.inter(16, weight: .regular))
                .foregroundStyle(AppColors.secondaryText)
        }
        .padding(.bottom, 5)
    }
    
    // MARK: - Mantra Row
    
    private func mantraRow(
        _ mantra: MantraItem
    ) -> some View {
        
        MantraRowView(
            mantra: mantra,
            isSelected: selectedMantraID == mantra.id,
            onSelect: {
                
                selectedMantraID = mantra.id
                
                // Send selected mantra to ChantView.
                onBeginChant(mantra.title)
            },
            onDelete: {
                
                withAnimation(.easeInOut(duration: 0.3)) {
                    
                    viewModel.deleteMantra(
                        mantra,
                        context: modelContext
                    )
                }
            }
        )
        .transition(.opacity.combined(with: .move(edge: .bottom)))
    }
    
    // MARK: - Empty State
    
    private var customEmptyState: some View {
        
        VStack(spacing: 12) {
            
            Image(systemName: "text.book.closed")
                .font(.system(size: 35))
                .foregroundStyle(AppColors.primary)
            
            Text("Your personal mantras")
                .font(AppFont.inter(20, weight: .regular))
                .foregroundStyle(AppColors.primaryText)
            
            Text("Add your own mantra to begin your personal collection.")
                .font(AppFont.inter(14, weight: .regular))
                .foregroundStyle(AppColors.secondaryText)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 30)
    }
    
    // MARK: - Add Mantra Button
    
    private var addMantraButton: some View {
        
        Button {
            
            showAddMantra = true
            
        } label: {
            
            HStack(spacing: 12) {
                
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 21))
                
                Text("Add your own mantra")
                    .font(AppFont.inter(18, weight: .semibold))
            }
            .foregroundStyle(AppColors.primary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 19)
            .malaGlass(
                in: RoundedRectangle(cornerRadius: 22)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 22)
                    .stroke(
                        AppColors.primary.opacity(0.4),
                        lineWidth: 1
                    )
            }
        }
        .buttonStyle(.plain)
    }
    
    // MARK: - Body
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            ScrollView(showsIndicators: false) {
                
                VStack(alignment: .leading, spacing: 30) {
                    
                    header
                    
                    searchBar
                    
                    // MARK: Daily Mantras
                    
                    VStack(alignment: .leading, spacing: 15) {
                        
                        sectionHeader(
                            title: "Daily Mantras",
                            subtitle: "Traditional mantras for your practice."
                        )
                        
                        if filteredDailyMantras.isEmpty {
                            
                            Text("No matching daily mantras.")
                                .foregroundStyle(AppColors.secondaryText)
                            
                        } else {
                            
                            LazyVStack(spacing: 15) {
                                
                                ForEach(filteredDailyMantras) { mantra in
                                    mantraRow(mantra)
                                }
                            }
                        }
                    }
                    
                    // MARK: My Mantras
                    
                    VStack(alignment: .leading, spacing: 15) {
                        
                        sectionHeader(
                            title: "My Mantras",
                            subtitle: "Your personal collection."
                        )
                        
                        if filteredCustomMantras.isEmpty {
                            
                            customEmptyState
                            
                        } else {
                            
                            LazyVStack(spacing: 15) {
                                
                                ForEach(filteredCustomMantras) { mantra in
                                    mantraRow(mantra)
                                }
                            }
                        }
                        
                        addMantraButton
                    }
                    
                    Text("Your words. Your rhythm. Your practice.")
                        .font(AppFont.inter(14, weight: .regular))
                        .foregroundStyle(AppColors.secondaryText)
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)
                        .padding(.vertical, 12)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 25)
            }
        }
        .background(AppColors.background.ignoresSafeArea())
        
        // MARK: Load Custom Mantras
        
        .onAppear {
            viewModel.loadMantras(context: modelContext)
        }
        
        // MARK: Add Mantra Sheet
        
        .sheet(isPresented: $showAddMantra) {
            
            AddMantraView { title, subtitle in
                
                viewModel.addMantra(
                    title: title,
                    subtitle: subtitle,
                    context: modelContext
                )
            }
        }
    }
}
