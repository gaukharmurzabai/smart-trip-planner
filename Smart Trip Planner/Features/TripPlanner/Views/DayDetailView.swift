//
//  DayDetailView.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct DayDetailView: View {
    let dayPlan: DayPlan
    let city: String
    @State private var selectedPlace: Place?
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Day Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("День \(dayPlan.dayNumber)")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.darkText)
                        
                        Text("Общая стоимость: \(dayPlan.estimatedCost.formattedCurrency())")
                            .font(.headline)
                            .foregroundColor(AppColors.deepPurple)
                    }
                    .padding()
                    
                    // Places List
                    VStack(spacing: 12) {
                        ForEach(dayPlan.places) { place in
                            PlaceCard(place: place) {
                                selectedPlace = place
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .background(AppColors.lightGray)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Готово") {
                        dismiss()
                    }
                    .foregroundColor(AppColors.deepPurple)
                }
            }
        }
        .sheet(item: $selectedPlace) { place in
            PlaceDetailView(place: place)
        }
    }
}

#Preview {
    DayDetailView(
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
                    openingHours: "10:00 - 22:00",
                    address: "ул. Абая, 150"
                )
            ],
            estimatedCost: 5000
        ),
        city: "Алматы"
    )
}
