//
//  StyleCard.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct StyleCard: View {
    let style: TravelStyle
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 12) {
                Image(systemName: style.iconName)
                    .font(.system(size: 32))
                    .foregroundColor(isSelected ? .white : AppColors.deepPurple)
                
                Text(style.displayName)
                    .font(.headline)
                    .foregroundColor(isSelected ? .white : AppColors.darkText)
                
                Text(style.description)
                    .font(.caption)
                    .foregroundColor(isSelected ? .white.opacity(0.9) : AppColors.secondaryText)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(isSelected ? AppColors.deepPurple : AppColors.lightGray)
            .cornerRadius(16)
        }
    }
}

#Preview {
    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
        ForEach(TravelStyle.allCases, id: \.self) { style in
            StyleCard(style: style, isSelected: style == .gastronomy, action: {})
        }
    }
    .padding()
}
