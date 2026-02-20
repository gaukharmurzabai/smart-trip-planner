//
//  SecondaryButton.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct SecondaryButton: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundColor(AppColors.deepPurple)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(AppColors.deepPurple, lineWidth: 2)
                )
                .cornerRadius(16)
        }
    }
}

#Preview {
    SecondaryButton(title: "Отмена", action: {})
        .padding()
}
