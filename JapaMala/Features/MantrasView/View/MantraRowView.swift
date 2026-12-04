//
//  MantraRowView.swift
//  JapaMala
//
//  Created by Akash Belekar on 24/11/26.
//
import SwiftUI

struct MantraRowView: View {
    
    let mantra: MantraItem
    let isSelected: Bool
    let onSelect: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        
        Button(action: onSelect) {
            
            HStack(alignment: .center, spacing: 16) {
                
                VStack(alignment: .leading, spacing: 10) {
                    
                    Text(mantra.title)
                        .font(
                            AppFont.lora(26, weight: .regular ))
                        .foregroundStyle(AppColors.primaryText)
                        .multilineTextAlignment(.leading)
                    
                    Text(mantra.subtitle)
                        .font(AppFont.inter(16, weight: .regular))
                        .foregroundStyle(AppColors.secondaryText)
                        .multilineTextAlignment(.leading)
                    
                    if isSelected {
                        Text("Selected for your practice")
                            .font(AppFont.inter(16, weight: .medium))
                            .foregroundStyle(AppColors.primary)
                            .padding(.top, 7)
                    }
                }
                
                Spacer(minLength: 4)
                
                if isSelected {
                    
                    Image(systemName: "checkmark")
                        .font(AppFont.inter(24, weight: .semibold))
                        .foregroundStyle(AppColors.surface)
                        .frame(width: 70, height: 70)
                        .background(AppColors.primary)
                        .clipShape(Circle())
                    
                } else {
                    
                    Image(systemName: "chevron.right")
                        .font(AppFont.inter(24, weight: .semibold))
                        .foregroundStyle(AppColors.primary)
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .malaGlass(
                in: RoundedRectangle(cornerRadius: 30)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 30)
                    .stroke(
                        isSelected
                        ? AppColors.primary.opacity(0.55)
                        : AppColors.border.opacity(0.5),
                        lineWidth: isSelected ? 1.5 : 1
                    )
            }
        }
        .buttonStyle(.plain)
        .contextMenu {
            
            if mantra.isCustom {
                
                Button(role: .destructive) {
                    onDelete()
                } label: {
                    Label(
                        "Delete Mantra",
                        systemImage: "trash"
                    )
                }
            }
        }
    }
}
