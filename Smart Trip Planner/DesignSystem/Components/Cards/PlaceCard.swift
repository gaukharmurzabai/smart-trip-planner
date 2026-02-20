//
//  PlaceCard.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct PlaceCard: View {
    let place: Place
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                // Placeholder for image
                RoundedRectangle(cornerRadius: 12)
                    .fill(AppColors.softLavender)
                    .frame(width: 80, height: 80)
                    .overlay(
                        Image(systemName: iconForCategory(place.category))
                            .foregroundColor(AppColors.deepPurple)
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(place.name)
                        .font(.headline)
                        .foregroundColor(AppColors.darkText)
                        .lineLimit(2)
                    
                    Text(place.description)
                        .font(.caption)
                        .foregroundColor(AppColors.secondaryText)
                        .lineLimit(2)
                    
                    Spacer()
                    
                    Text(place.estimatedCost.formattedCompactCurrency())
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(AppColors.deepPurple)
                }
                
                Spacer()
            }
            .padding()
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
    }
    
    private func iconForCategory(_ category: Place.PlaceCategory) -> String {
        switch category {
        case .restaurant: return "fork.knife"
        case .hotel: return "bed.double.fill"
        case .attraction: return "mappin.circle.fill"
        case .activity: return "figure.run"
        case .transport: return "car.fill"
        case .spa: return "spa"
        case .shopping: return "bag.fill"
        }
    }
}

#Preview {
    PlaceCard(
        place: Place(
            id: "1",
            name: "Ресторан Астана",
            description: "Лучший ресторан в городе",
            category: .restaurant,
            coordinates: Coordinates(latitude: 51.1694, longitude: 71.4491),
            estimatedCost: 5000,
            imageURL: nil,
            openingHours: "10:00 - 22:00",
            address: "ул. Абая, 150"
        ),
        action: {}
    )
    .padding()
}
