//
//  HomeView.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var navigateToGeneration = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Планируйте поездку")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.darkText)
                        
                        Text("Выберите параметры для создания идеального маршрута")
                            .font(.subheadline)
                            .foregroundColor(AppColors.secondaryText)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    // City Selection
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Город")
                            .font(.headline)
                            .foregroundColor(AppColors.darkText)
                        
                        CitySearchField(
                            text: $viewModel.selectedCity,
                            placeholder: "Выберите город",
                            cities: viewModel.popularCities,
                            onCitySelected: { city in
                                viewModel.selectedCity = city
                            }
                        )
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(viewModel.popularCities, id: \.self) { city in
                                    CityCard(
                                        cityName: city,
                                        isSelected: viewModel.selectedCity == city,
                                        action: {
                                            viewModel.selectedCity = city
                                        }
                                    )
                                }
                            }
                        }
                    }
                    
                    // Budget
                    BudgetSlider(
                        value: $viewModel.budget,
                        range: 50000...500000
                    )
                    
                    // Style Selection
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Стиль отдыха")
                            .font(.headline)
                            .foregroundColor(AppColors.darkText)
                        
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            ForEach(TravelStyle.allCases, id: \.self) { style in
                                StyleCard(
                                    style: style,
                                    isSelected: viewModel.selectedStyle == style,
                                    action: {
                                        viewModel.selectedStyle = style
                                    }
                                )
                            }
                        }
                    }
                    
                    // Dates
                    DateRangePicker(
                        startDate: $viewModel.startDate,
                        duration: $viewModel.duration
                    )
                    
                    // Generate Button
                    PrimaryButton(
                        title: "Создать маршрут",
                        action: {
                            navigateToGeneration = true
                        }
                    )
                    .disabled(!viewModel.canGenerateTrip)
                    .opacity(viewModel.canGenerateTrip ? 1 : 0.5)
                    
                    // Recent Trips
                    if !viewModel.recentTrips.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Последние поездки")
                                .font(.headline)
                                .foregroundColor(AppColors.darkText)
                            
                            ForEach(viewModel.recentTrips) { trip in
                                NavigationLink(destination: TripPlanView(trip: trip)) {
                                    DayPlanCard(dayPlan: trip.days.first ?? DayPlan(dayNumber: 1), action: {})
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .background(AppColors.lightGray)
            .navigationBarHidden(true)
        }
        .fullScreenCover(isPresented: $navigateToGeneration) {
            if let style = viewModel.selectedStyle {
                TripGenerationView(
                    city: viewModel.selectedCity,
                    budget: viewModel.budget,
                    style: style,
                    startDate: viewModel.startDate,
                    duration: viewModel.duration
                )
            }
        }
    }
}

#Preview {
    HomeView()
}
