//
//  DayPlanCard.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct DayPlanCard: View {
    let dayPlan: DayPlan
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("День \(dayPlan.dayNumber)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(AppColors.darkText)
                    
                    Spacer()
                    
                    Text(dayPlan.estimatedCost.formattedCompactCurrency())
                        .font(.subheadline)
                        .foregroundColor(AppColors.deepPurple)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(dayPlan.places.prefix(3)) { place in
                        HStack {
                            Image(systemName: iconForCategory(place.category))
                                .foregroundColor(AppColors.deepPurple)
                                .frame(width: 20)
                            
                            Text(place.name)
                                .font(.subheadline)
                                .foregroundColor(AppColors.darkText)
                            
                            Spacer()
                        }
                    }
                    
                    if dayPlan.places.count > 3 {
                        Text("+ еще \(dayPlan.places.count - 3)")
                            .font(.caption)
                            .foregroundColor(AppColors.secondaryText)
                    }
                }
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
    DayPlanCard(
        dayPlan: DayPlan(
            dayNumber: 1,
            places: [
                Place(
                    id: "1",
                    name: "Ресторан Астана",
                    description: "Лучший ресторан",
                    category: .restaurant,
                    coordinates: Coordinates(latitude: 51.1694, longitude: 71.4491),
                    estimatedCost: 5000,
                    imageURL: nil,
                    openingHours: nil,
                    address: nil
                )
            ],
            estimatedCost: 5000
        ),
        action: {}
    )
    .padding()
}
