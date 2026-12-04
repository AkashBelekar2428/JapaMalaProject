//
//  RootView.swift
//  JapaMala
//
//  Created by Akash Belekar on 21/11/26.
//

//MARK: Main navigation controller
//MARK: Controls which page appears when a tab is selected.

import SwiftUI

// Stores currently selected tab
//@State: Stores selected tab

struct RootView: View {
    
    @State private var selectedTab: AppTab = .home
    @State private var showSettings = false
    
    // Shared mantra selection between screens.
    @State private var mantraToChant: String?
    
    var body: some View {
        
        ZStack {
            
            AppColors.background
                .ignoresSafeArea()
            
            Group {
                
                switch selectedTab {
                    
                case .home:
                    
                    HomeView(
                        onBeginPractice: {
                            navigateToTab(.chant)
                        },
                        onSettingsTap: {
                            showSettings = true
                        },
                        dailyMantraToChant: $mantraToChant
                    )
                    
                case .chant:
                    
                    ChantView(
                        incomingMantra: $mantraToChant
                    )
                    
                case .mantras:
                    
                    MantraView { mantra in
                        
                        mantraToChant = mantra
                        navigateToTab(.chant)
                    }
                    
                case .history:
                    
                    HistoryView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            
            CustomTabBar(selectedTab: $selectedTab)
        }
        .sheet(isPresented: $showSettings) {
            SettingsView()
        }
        .preferredColorScheme(.light)
    }
    
    private func navigateToTab(_ tab: AppTab) {
        
        withAnimation(
            .spring(
                response: 0.45,
                dampingFraction: 0.78
            )
        ) {
            selectedTab = tab
        }
    }
}
