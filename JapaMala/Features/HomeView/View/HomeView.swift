//
//  HomeView.swift
//  JapaMala
//
//  Created by Akash Belekar on 20/11/26.
//


import SwiftUI

struct HomeView: View {
    
    // MARK: - Properties
    var onBeginPractice: () -> Void
    var onSettingsTap: () -> Void
    
    @Binding var dailyMantraToChant: String?
    
    
    // MARK: - Body
    
    var body: some View {
        
        ZStack {
            
            AppColors.background
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                
                VStack(alignment: .leading, spacing: 8) {
                    
                    // MARK: Header
                    
                    headerSection
                    
                    
                    // MARK: Welcome
                    
                    welcomeSection
                        .padding(.top, 8)
                    
                    // MARK: Daily Ritual
                    
                    DailyDeityCard { mantra in
                        
                        dailyMantraToChant = mantra
                        
                        onBeginPractice()
                    }
                    .padding(.top, 4)
                    
                    // MARK: Reminder
                    
                    reminderSection
                        .padding(.top, 8)
                }
                .padding(.horizontal, 24)
                .padding(.top, 10)
                .padding(.bottom, 10)
            }
        }
        .preferredColorScheme(.light)
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        
        HStack {
            
            Text("mala")
                .font(AppFont.lora(30, weight: .regular))
                .foregroundStyle(AppColors.primary)
            
            Spacer()
            
            Button {
                onSettingsTap()
            } label: {
                
                Image("setting_icon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 25, height: 25)
                    .foregroundStyle(AppColors.primary)
                    .frame(width: 50, height: 50)
            }
            .malaGlass(in: Circle())
            .buttonStyle(.plain)
            .accessibilityLabel("Settings")
        }
    }
    
    // MARK: - Welcome Section
    
    private var welcomeSection: some View {
        
        VStack(alignment: .leading, spacing: 4) {
            
            Text("A slower start. A softer day.")
                .font(AppFont.inter(16, weight: .regular))
                .foregroundStyle(AppColors.secondaryText)
            
            HStack(alignment: .center, spacing: 0) {
                
                VStack(alignment: .leading, spacing: 4) {
                    
                    Text("Come back")
                    Text("to yourself.")
                }
                .font(AppFont.lora(34, weight: .regular))
                .foregroundStyle(AppColors.primaryText)
                .fixedSize(horizontal: false, vertical: true)
                .lineSpacing(3)
                
                Spacer(minLength: 0)
                
                AnimatedMalaView()
                    .frame(width: 140, height: 145)
                    .fixedSize()
            }
            .frame(maxWidth: .infinity)
        }
    }
    
    // MARK: - Reminder Section
    
    private var reminderSection: some View {
        
        VStack(alignment: .leading, spacing: 18) {
            
            Text("A GENTLE REMINDER")
                .font(AppFont.inter(12, weight: .semibold))
                .foregroundStyle(AppColors.accent)
            
            Text("No rush. No perfect way.\nJust one bead, one breath.")
                .font(AppFont.lora(20, weight: .regular))
                .foregroundStyle(AppColors.primaryText)
                .fixedSize(horizontal: false, vertical: true)
                .lineSpacing(5)
            
            Text("A little practice is enough for today.")
                .font(AppFont.inter(14, weight: .regular))
                .foregroundStyle(AppColors.secondaryText)
                .padding(.top, 8)
        }
    }
}

