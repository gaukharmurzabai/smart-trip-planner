//
//  BudgetSlider.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct BudgetSlider: View {
    @Binding var value: Double
    let range: ClosedRange<Double>
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Бюджет")
                    .font(.headline)
                    .foregroundColor(AppColors.darkText)
                
                Spacer()
                
                Text(value.formattedCurrency())
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(AppColors.deepPurple)
            }
            
            Slider(value: $value, in: range, step: 10000)
                .tint(AppColors.deepPurple)
            
            HStack {
                Text(range.lowerBound.formattedCompactCurrency())
                    .font(.caption)
                    .foregroundColor(AppColors.secondaryText)
                
                Spacer()
                
                Text(range.upperBound.formattedCompactCurrency())
                    .font(.caption)
                    .foregroundColor(AppColors.secondaryText)
            }
        }
        .padding()
        .background(AppColors.lightGray)
        .cornerRadius(12)
    }
}

#Preview {
    BudgetSlider(value: .constant(100000), range: 50000...500000)
        .padding()
}
