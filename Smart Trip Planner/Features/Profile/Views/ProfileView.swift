//
//  ProfileView.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    VStack(spacing: 16) {
                        Circle()
                            .fill(AppColors.deepPurple)
                            .frame(width: 100, height: 100)
                            .overlay(
                                Text(viewModel.user?.name.prefix(1).uppercased() ?? "П")
                                    .font(.system(size: 40))
                                    .foregroundColor(.white)
                            )
                        
                        Text(viewModel.user?.name ?? "Пользователь")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.darkText)
                        
                        if let email = viewModel.user?.email, !email.isEmpty {
                            Text(email)
                                .font(.subheadline)
                                .foregroundColor(AppColors.secondaryText)
                        }
                    }
                    .padding()
                    
                    // Statistics
                    VStack(spacing: 16) {
                        StatCard(
                            title: "Всего поездок",
                            value: "\(viewModel.tripsCount)",
                            icon: "airplane.departure",
                            color: AppColors.deepPurple
                        )
                        
                        StatCard(
                            title: "Потрачено",
                            value: viewModel.totalSpent.formattedCompactCurrency(),
                            icon: "creditcard.fill",
                            color: AppColors.lightViolet
                        )
                        
                        StatCard(
                            title: "Средний бюджет",
                            value: viewModel.tripsCount > 0 
                                ? (viewModel.totalSpent / Double(viewModel.tripsCount)).formattedCompactCurrency()
                                : "0 ₸",
                            icon: "chart.bar.fill",
                            color: AppColors.deepPurple
                        )
                    }
                    .padding(.horizontal)
                    
                    // Trip History
                    if !viewModel.allTrips.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("История поездок")
                                .font(.headline)
                                .foregroundColor(AppColors.darkText)
                                .padding(.horizontal)
                            
                            ForEach(viewModel.allTrips.prefix(5)) { trip in
                                NavigationLink(destination: TripPlanView(trip: trip)) {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(trip.city)
                                                .font(.headline)
                                                .foregroundColor(AppColors.darkText)
                                            
                                            Text(trip.startDate.formattedDate())
                                                .font(.caption)
                                                .foregroundColor(AppColors.secondaryText)
                                        }
                                        
                                        Spacer()
                                        
                                        VStack(alignment: .trailing, spacing: 4) {
                                            Text(trip.totalEstimatedCost.formattedCompactCurrency())
                                                .font(.subheadline)
                                                .foregroundColor(AppColors.deepPurple)
                                            
                                            Text(trip.style.displayName)
                                                .font(.caption)
                                                .foregroundColor(AppColors.secondaryText)
                                        }
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                }
                .padding(.vertical)
            }
            .background(AppColors.lightGray)
            .navigationTitle("Профиль")
            .onAppear {
                viewModel.loadUser()
                viewModel.loadTrips()
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
                .frame(width: 50, height: 50)
                .background(color.opacity(0.1))
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(AppColors.secondaryText)
                
                Text(value)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(AppColors.darkText)
            }
            
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    ProfileView()
}
