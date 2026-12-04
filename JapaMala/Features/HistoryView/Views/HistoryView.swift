//
//  HistoryView.swift
//  JapaMala
//
//  Created by Akash Belekar on 24/11/26.
//

import SwiftUI
import SwiftData

struct HistoryView: View {
    
    @Query(
        sort: \JapaSession.sessionDate,
        order: .reverse
    )
    private var sessions: [JapaSession]
    
    private var historyViewModel: HistoryViewModel {
        HistoryViewModel(sessions: sessions)
    }
    
    var body: some View {
        
        ScrollView(showsIndicators: false) {
            
            VStack(alignment: .leading, spacing: 30) {
                
                // MARK: Header
                
                VStack(alignment: .leading, spacing: 14) {
                    
                    Text("EVERY RETURN COUNTS")
                        .font(AppFont.inter(12, weight: .semibold))
                        .foregroundStyle(AppColors.accent)
                    
                    Text("Your quiet growth.")
                        .font(AppFont.lora(30, weight: .regular))
                        .foregroundStyle(AppColors.primaryText)
                    
                    Text("A little more present, one day at a time.")
                        .font(AppFont.inter(16, weight: .regular))
                        .foregroundStyle(AppColors.secondaryText)
                }
                .padding(.top, 30)
                
                // MARK: Weekly Progress
                
                WeeklyProgressCard(
                    viewModel: historyViewModel
                )
                
                // MARK: Statistics
                
                HStack(spacing: 14) {
                    
                    HistoryStatCard(
                        value: historyViewModel.totalMalas,
                        title: "Malas completed"
                    )
                    
                    HistoryStatCard(
                        value: historyViewModel.totalChants,
                        title: "Chants offered"
                    )
                }
                
                // MARK: Motivation
                
                VStack(alignment: .leading, spacing: 15) {
                    
                    Text("MORE THAN A NUMBER")
                        .font(AppFont.inter(12, weight: .semibold))
                        .foregroundStyle(AppColors.accent)
                    
                    Text("The peace you carry matters more than the count.")
                        .font(AppFont.lora(22, weight: .regular))
                        .foregroundStyle(AppColors.primaryText)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    Text("Missed a day? Begin again, gently.")
                        .font(AppFont.inter(14, weight: .regular))
                        .foregroundStyle(AppColors.secondaryText)
                }
                .padding(.top, 10)
                
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 35)
        }
        .background(AppColors.background.ignoresSafeArea())
    }
}

#Preview {
    HistoryView()
        .modelContainer(
            for: JapaSession.self,
            inMemory: true
        )
}
