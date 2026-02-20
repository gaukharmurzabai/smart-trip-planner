//
//  CityCard.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct CityCard: View {
    let cityName: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                Text(cityName)
                    .font(.headline)
                    .foregroundColor(isSelected ? .white : AppColors.darkText)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(isSelected ? AppColors.deepPurple : AppColors.lightGray)
            .cornerRadius(12)
        }
    }
}

#Preview {
    HStack {
        CityCard(cityName: "Алматы", isSelected: true, action: {})
        CityCard(cityName: "Астана", isSelected: false, action: {})
    }
    .padding()
}
