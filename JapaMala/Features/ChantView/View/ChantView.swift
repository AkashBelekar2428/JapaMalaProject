//
//  ChantView.swift
//  JapaMala
//
//  Created by Akash Belekar on 22/11/26.
//


import SwiftUI
import AudioToolbox
import UIKit
import SwiftData

struct ChantView: View {
    
    // MARK: - Properties
    
    @State private var count = 0
    @State private var soundEnabled = false
    @State private var vibrationEnabled = true
    @State private var showFinishAlert = false
    
    @State private var isCompleting = false
    @State private var isCelebrating = false
    
    @Binding var incomingMantra: String?
    
    // MARK: - Chant Options
    
    private let chantOptions = [11, 21, 54, 108]
    
    private let mantraOptions = [
        "ॐ नमः शिवाय",
        "ॐ हनुमते नमः",
        "ॐ गं गणपतये नमः",
        "ॐ नमो भगवते वासुदेवाय",
        "ॐ श्रीं महालक्ष्म्यै नमः",
        "ॐ शं शनैश्चराय नमः",
        "ॐ सूर्याय नमः"
    ]
    
    // MARK: - Dynamic Deity Background
    
    private var deityBackgroundName: String? {
        
        switch selectedMantra {
        case "ॐ नमः शिवाय":
            return "shiva.png"
            
        case "ॐ हनुमते नमः":
            return "hanuman.png"
            
        case "ॐ गं गणपतये नमः":
            return "ganesha.png"
            
        case "ॐ नमो भगवते वासुदेवाय":
            return "vishnu.png"
            
        case "ॐ श्रीं महालक्ष्म्यै नमः":
            return "lakshmi.png"
            
        case "ॐ शं शनैश्चराय नमः":
            return "shanidev.png"
            
        case "ॐ सूर्याय नमः":
            return "suryadev.png"
            
        default:
            return nil
        }
    }
    
    // MARK: - Full Screen Deity Background
    
    @ViewBuilder
    private var deityBackground: some View {
        
        if let imageName = deityBackgroundName {
            
            GeometryReader { proxy in
                
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(
                        width: proxy.size.width,
                        height: proxy.size.height
                    )
                    .opacity(0.12)
                    .transition(.opacity)
            }
            .ignoresSafeArea()
            .id(imageName)
            
        } else {
            
            Color.clear
        }
    }
    
    
    // MARK: - User Selection
    
    @State private var selectedTarget = 11
    
    @State private var selectedMantra = "ॐ नमः शिवाय"
    
    @State private var completedRounds = 0
    
    @Environment(\.modelContext) private var modelContext
    
    // MARK: - Dynamic Values
    
    private var totalChants: Int {
        selectedTarget
    }
    
    private var beadCount: Int {
        selectedTarget
    }
    
    // MARK: - Computed Properties
    
    private var activeBead: Int {
        min(count, beadCount - 1)
    }
    
    // MARK: - Save Completed Chant Session
    
    private func saveChantSession() {
        
        guard count > 0 else { return }
        
        let session = JapaSession(
            mantraTitle: selectedMantra,
            sessionDate: .now,
            chantCount: count
        )
        
        modelContext.insert(session)
        
        do {
            try modelContext.save()
            print("Successfully saved \(count) chants!")
        } catch {
            print("Failed to save chanting session: \(error.localizedDescription)")
        }
    }
    
    
    // MARK: - Body
    
    var body: some View {
        
        
        GeometryReader { geometry in
            
            let compact = geometry.size.height < 750
            let ringSize = min(geometry.size.width - 76, 280)
            
            ZStack {
                
                // MARK: - Base Background
                AppColors.background
                    .ignoresSafeArea()
                
                // MARK: - Fixed Full Screen Deity Background
                deityBackground
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
                
                // MARK: - Chant Content
                ScrollView {
                    VStack(spacing: 0) {
                        
                        header
                            .padding(.top, compact ? 12 : 25)
                        
                        Spacer(minLength: 15)
                        
                        mantraSection
                        
                        Spacer(minLength: 10)
                        
                        goalPicker
                        
                        Spacer(minLength: 15)
                        
                        MalaProgressRing(
                            count: count,
                            totalChants: totalChants,
                            beadCount: beadCount,
                            activeBead: activeBead,
                            isCelebrating: isCelebrating
                        )
                        .frame(width: ringSize, height: ringSize)
                        
                        Spacer(minLength: 10)
                        
                        Text("Breathe gently. There is no hurry.")
                            .font(AppFont.inter(16, weight: .regular))
                            .foregroundStyle(AppColors.secondaryText)
                            .multilineTextAlignment(.center)
                        
                        Spacer(minLength: 15)
                        
                        countButton
                        
                        HStack(spacing: 12) {
                            
                            settingButton(
                                title: soundEnabled ? "Sound on" : "Sound off",
                                icon: soundEnabled
                                ? "speaker.wave.2"
                                : "speaker.slash",
                                isEnabled: soundEnabled
                            ) {
                                soundEnabled.toggle()
                            }
                            .malaGlass(in: Capsule())
                            
                            settingButton(
                                title: vibrationEnabled
                                ? "Vibration on"
                                : "Vibration off",
                                icon: "iphone.radiowaves.left.and.right",
                                isEnabled: vibrationEnabled
                            ) {
                                vibrationEnabled.toggle()
                            }
                            .malaGlass(in: Capsule())
                        }
                        .padding(.top, 18)
                        
                        Spacer(minLength: 20)
                        
                        Button {
                            showFinishAlert = true
                        } label: {
                            Text("Reset")
                                .font(AppFont.inter(14, weight: .medium))
                                .foregroundStyle(AppColors.secondaryText)
                                .frame(maxWidth: 100)
                                .padding(.vertical, 12)
                        }
                        .buttonStyle(.plain)
                        .malaGlass(in: Capsule())
                        
                        Spacer(minLength: 12)
                    }
                    .padding(.horizontal, 22)
                }
                .scrollIndicators(.hidden)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.clear)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .animation(
                .easeInOut(duration: 0.4),
                value: deityBackgroundName
            )
        }
        .alert("Finish your practice?", isPresented: $showFinishAlert) {
            
            Button("Continue", role: .cancel) { }
            
            Button("Reset", role: .destructive) {
                count = 0
            }
            
        } message: {
            Text("Your current chant count is \(count) of \(totalChants).")
                .font(AppFont.inter(14, weight: .regular))
        }
        .onAppear {
            applyIncomingMantra()
        }
        .onChange(of: incomingMantra) { _, _ in
            applyIncomingMantra()
        }
    }
    
    
    // MARK: - Receive Daily Mantra
    
    
    private func applyIncomingMantra() {
        
        guard let mantra = incomingMantra,
              !mantra.trimmingCharacters(
                in: .whitespacesAndNewlines
              ).isEmpty
                else {
            return
        }
        
        selectedMantra = mantra
        
        // Start a fresh chanting session.
        count = 0
        completedRounds = 0
        
        incomingMantra = nil
    }
    
    
    private var goalPicker: some View {
        
        VStack(spacing: 10) {
            
            Text("CHOOSE YOUR COUNT")
                .font(AppFont.inter(14, weight: .regular))
                .foregroundStyle(AppColors.secondaryText)
            
            HStack(spacing: 8) {
                
                ForEach(chantOptions, id: \.self) { goal in
                    
                    Button {
                        
                        guard !isCompleting else { return }
                        
                        withAnimation(.spring(response: 0.3)) {
                            selectedTarget = goal
                            count = 0
                            completedRounds = 0
                        }
                        
                    } label: {
                        
                        Text("\(goal)")
                            .font(AppFont.inter(16, weight: .semibold))
                            .foregroundStyle(
                                selectedTarget == goal
                                ? .white
                                : AppColors.primary
                            )
                            .frame(maxWidth: .infinity)
                            .frame(height: 38)
                            .background(
                                selectedTarget == goal
                                ? AppColors.primary
                                : AppColors.cardBackground,
                                in: Capsule()
                            )
                    }
                    .buttonStyle(.plain)
                    .malaGlass(in: Capsule())
                    .animation(
                        .spring(response: 0.4, dampingFraction: 0.75),
                        value: selectedTarget
                    )
                }
            }
        }
        .disabled(isCompleting)
    }
    
    private var totalRounds: Int {
        max(1, selectedTarget / 108)
    }
    
    
    // MARK: - Header
    
    private var header: some View {
        
        HStack {
            
            Text("TODAYS YOUR CHANT")
                .font(AppFont.inter(12, weight: .semibold))
                .foregroundStyle(AppColors.primary)
            
            Spacer()
            
            Text("\(completedRounds + 0) MALA DONE")
                .font(AppFont.inter(14, weight: .regular))
                .foregroundStyle(AppColors.secondaryText)
        }
    }
    
    // MARK: - Mantra Section
    
    private var mantraSection: some View {
        VStack(spacing: 9) {
            Menu {
                ForEach(mantraOptions, id: \.self) { mantra in
                    Button {
                        selectMantra(mantra)
                    } label: {
                        if selectedMantra == mantra {
                            Label(mantra, systemImage: "checkmark")
                        } else {
                            Text(mantra)
                        }
                    }
                }
            } label: {
                HStack(spacing: 7) {
                    Text(selectedMantra)
                        .font(.system(
                            size: 27,
                            weight: .regular,
                            design: .serif
                        ))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                    
                    Image(systemName: "chevron.down")
                        .font(.system(size: 12, weight: .medium))
                }
                .foregroundStyle(AppColors.primaryText)
            }
        }
    }
    
    private func selectMantra(_ mantra: String) {
        
        withAnimation(.spring(response: 0.35)) {
            selectedMantra = mantra
            count = 0
            completedRounds = 0
        }
    }
    
    // MARK: - Count Button
    
    private var countButton: some View {
        
        Button {
            
            guard count < totalChants && !isCompleting else {
                return
            }
            
            let nextCount = count + 1
            
            withAnimation(.spring(response: 0.4)) {
                count = nextCount
            }
            
            if nextCount == totalChants {
                completeMala()
            } else {
                if vibrationEnabled {
                    UIImpactFeedbackGenerator(style: .light)
                        .impactOccurred()
                }
                
                if soundEnabled {
                    AudioServicesPlaySystemSound(1104)
                }
            }
            
        } label: {
            
            HStack(spacing: 14) {
                
                Image(systemName: "plus")
                    .font(.system(size: 25, weight: .medium))
                
                Text("Tap to count")
                    .font(AppFont.inter(20, weight: .bold))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 64)
            .background {
                Capsule()
                    .fill(AppColors.primary)
                    .malaGlass(in: Capsule())
            }
            .overlay {
                Capsule()
                    .strokeBorder(
                        Color.white.opacity(0.25),
                        lineWidth: 1
                    )
            }
        }
        .buttonStyle(.plain)
        .disabled(isCompleting)
        .opacity(isCompleting ? 0.7 : 1)
    }
    
    // MARK: - Complete Mala
    
    private func completeMala() {
        
        guard !isCompleting else { return }
        
        isCompleting = true
        completedRounds += 1
        
        // Save completed chanting session
        saveChantSession()
        
        // Completion vibration
        if vibrationEnabled {
            UINotificationFeedbackGenerator()
                .notificationOccurred(.success)
        }
        
        // Completion sound
        if soundEnabled {
            AudioServicesPlaySystemSound(1025)
        }
        
        // Celebration animation
        withAnimation(.easeInOut(duration: 0.3)) {
            isCelebrating = true
        }
        
        // Reset for next round
        Task { @MainActor in
            
            try? await Task.sleep(
                nanoseconds: 1_200_000_000
            )
            
            withAnimation(.spring(response: 0.6)) {
                count = 0
                isCelebrating = false
                isCompleting = false
            }
        }
    }
    
    
    // MARK: - Setting Button
    
    private func settingButton(
        title: String,
        icon: String,
        isEnabled: Bool,
        action: @escaping () -> Void
    ) -> some View {
        
        Button(action: action) {
            
            HStack(spacing: 9) {
                
                Image(systemName: icon)
                    .font(.system(size: 19, weight: .medium))
                
                Text(title)
                    .font(AppFont.inter(14, weight: .medium))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .foregroundStyle(AppColors.primary)
            .frame(maxWidth: .infinity)
            .frame(height: 48)
            .background(
                AppColors.cardBackground.opacity(
                    isEnabled ? 1 : 0.75
                ),
                in: RoundedRectangle(cornerRadius: 18)
            )
        }
        .buttonStyle(.plain)
    }
}


// MARK: - Mala Progress Ring

struct MalaProgressRing: View {
    
    let count: Int
    let totalChants: Int
    let beadCount: Int
    let activeBead: Int
    let isCelebrating: Bool
    
    private let radius: CGFloat = 118
    
    // Dynamic bead sizes
    private var beadSize: CGFloat {
        
        switch beadCount {
        case 1...11: return 13
        case 12...30: return 10
        case 31...60: return 8
        default: return 5.5
        }
    }
    
    var body: some View {
        
        GeometryReader { geometry in
            
            let centerX = geometry.size.width / 2
            let centerY = geometry.size.height / 2
            
            ZStack {
                
                // MARK: Circular Beads
                
                ForEach(0..<beadCount, id: \.self) { index in
                    
                    let angle = Double(index) *
                    (360.0 / Double(beadCount))
                    
                    let radians = angle * .pi / 180
                    
                    let x = centerX +
                    radius * sin(radians)
                    
                    let y = centerY -
                    radius * cos(radians)
                    
                    Circle()
                    
                        .fill(beadColor(for: index))
                    
                        .frame(
                            width: index == activeBead
                            ? beadSize + 3
                            : beadSize,
                            height: index == activeBead
                            ? beadSize + 3
                            : beadSize
                        )
                    
                        .position(x: x, y: y)
                    
                        .scaleEffect(
                            isCelebrating ? 1.35 : 1.0
                        )
                    
                        .opacity(
                            isCelebrating ? 0.75 : 1.0
                        )
                    
                        .shadow(
                            color: index == activeBead
                            ? AppColors.accent.opacity(0.3)
                            : .clear,
                            radius: 5
                        )
                    
                        .animation(
                            .spring(
                                response: 0.4,
                                dampingFraction: 0.7
                            ),
                            value: activeBead
                        )
                    
                        .animation(
                            .easeInOut(duration: 0.3),
                            value: isCelebrating
                        )
                }
                
                // MARK: Center Counter
                
                VStack(spacing: 8) {
                    
                    Text("\(count)")
                        .font(AppFont.lora(80, weight: .regular))
                        .monospacedDigit()
                        .foregroundStyle(AppColors.primaryText)
                        .contentTransition(.numericText())
                    
                    Text("of \(totalChants) chants")
                        .font(AppFont.inter(16, weight: .regular))
                        .foregroundStyle(AppColors.secondaryText)
                    
                    Text("ONE BEAD AT A TIME")
                        .font(AppFont.inter(12, weight: .semibold))
                        .foregroundStyle(AppColors.primary)
                        .padding(.top, 1)
                }
                .scaleEffect(isCelebrating ? 1.04 : 1.0)
                .animation(
                    .easeInOut(duration: 0.3),
                    value: isCelebrating
                )
            }
            .frame(
                width: geometry.size.width,
                height: geometry.size.height
            )
        }
    }
    
    // MARK: Bead Color
    
    private func beadColor(for index: Int) -> Color {
        
        if index < activeBead {
            return AppColors.primary
        }
        
        if index == activeBead {
            return AppColors.accent
        }
        
        return AppColors.cardBackground
    }
}

// MARK: - Preview

#Preview {
    ChantView(incomingMantra: .constant(nil))
        .background(AppColors.background)
}
