//
//  FavoritesView.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct FavoritesView: View {
    @StateObject private var viewModel = FavoritesViewModel()
    
    var body: some View {
        NavigationView {
            Group {
                if viewModel.savedTrips.isEmpty {
                    EmptyFavoritesView()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(viewModel.savedTrips) { trip in
                                NavigationLink(destination: TripPlanView(trip: trip)) {
                                    DayPlanCard(dayPlan: trip.days.first ?? DayPlan(dayNumber: 1), action: {})
                                        .contextMenu {
                                            Button(role: .destructive, action: {
                                                viewModel.deleteTrip(trip)
                                            }) {
                                                Label("Удалить", systemImage: "trash")
                                            }
                                        }
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .background(AppColors.lightGray)
            .navigationTitle("Избранное")
            .onAppear {
                viewModel.loadData()
            }
        }
    }
}

struct EmptyFavoritesView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "heart.slash")
                .font(.system(size: 60))
                .foregroundColor(AppColors.secondaryText)
            
            Text("Нет сохраненных поездок")
                .font(.headline)
                .foregroundColor(AppColors.darkText)
            
            Text("Создайте свою первую поездку на главном экране")
                .font(.subheadline)
                .foregroundColor(AppColors.secondaryText)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
    }
}

#Preview {
    FavoritesView()
}
