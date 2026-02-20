//
//  PlaceDetailView.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI
import MapKit

struct PlaceDetailView: View {
    let place: Place
    @Environment(\.dismiss) var dismiss
    @State private var region: MKCoordinateRegion
    
    init(place: Place) {
        self.place = place
        _region = State(initialValue: MKCoordinateRegion(
            center: place.coordinates.location,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        ))
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Image placeholder
                    RoundedRectangle(cornerRadius: 0)
                        .fill(AppColors.softLavender)
                        .frame(height: 250)
                        .overlay(
                            Image(systemName: iconForCategory(place.category))
                                .font(.system(size: 60))
                                .foregroundColor(AppColors.deepPurple)
                        )
                    
                    VStack(alignment: .leading, spacing: 16) {
                        // Title and Price
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(place.name)
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(AppColors.darkText)
                                
                                Text(place.description)
                                    .font(.subheadline)
                                    .foregroundColor(AppColors.secondaryText)
                            }
                            
                            Spacer()
                            
                            Text(place.estimatedCost.formattedCurrency())
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(AppColors.deepPurple)
                        }
                        
                        Divider()
                        
                        // Details
                        if let address = place.address {
                            DetailRow(icon: "mappin.circle.fill", text: address)
                        }
                        
                        if let hours = place.openingHours {
                            DetailRow(icon: "clock.fill", text: hours)
                        }
                        
                        DetailRow(
                            icon: "location.fill",
                            text: "\(String(format: "%.4f", place.coordinates.latitude)), \(String(format: "%.4f", place.coordinates.longitude))"
                        )
                        
                        Divider()
                        
                        // Map
                        Text("Расположение")
                            .font(.headline)
                            .foregroundColor(AppColors.darkText)
                        
                        Map(coordinateRegion: $region)
                            .frame(height: 200)
                            .cornerRadius(12)
                            .overlay(
                                Image(systemName: "mappin.circle.fill")
                                    .font(.title)
                                    .foregroundColor(AppColors.deepPurple)
                            )
                    }
                    .padding()
                }
            }
            .background(AppColors.lightGray)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        IconButton(iconName: "heart", action: {
                            // Favorite action
                        })
                        IconButton(iconName: "square.and.arrow.up", action: {
                            // Share action
                        })
                    }
                }
            }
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

struct DetailRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(AppColors.deepPurple)
                .frame(width: 24)
            
            Text(text)
                .font(.subheadline)
                .foregroundColor(AppColors.darkText)
        }
    }
}

#Preview {
    PlaceDetailView(
        place: Place(
            id: "1",
            name: "Ресторан Астана",
            description: "Лучший ресторан в городе с традиционной кухней",
            category: .restaurant,
            coordinates: Coordinates(latitude: 51.1694, longitude: 71.4491),
            estimatedCost: 5000,
            imageURL: nil,
            openingHours: "10:00 - 22:00",
            address: "ул. Абая, 150"
        )
    )
}
