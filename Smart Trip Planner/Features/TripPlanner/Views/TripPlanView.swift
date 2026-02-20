//
//  TripPlanView.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct TripPlanView: View {
    let trip: Trip
    @State private var selectedDay: DayPlan?
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header Info
                    VStack(alignment: .leading, spacing: 12) {
                        Text(trip.city)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.darkText)
                        
                        HStack {
                            Label(trip.startDate.formattedDate(), systemImage: "calendar")
                            Label("\(trip.duration) дней", systemImage: "clock")
                            Label(trip.style.displayName, systemImage: trip.style.iconName)
                        }
                        .font(.subheadline)
                        .foregroundColor(AppColors.secondaryText)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    // Budget Summary
                    BudgetSummaryCard(budget: trip.budget)
                    
                    // Days
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Маршрут")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.darkText)
                        
                        ForEach(trip.days) { dayPlan in
                            DayPlanCard(dayPlan: dayPlan) {
                                selectedDay = dayPlan
                            }
                        }
                    }
                }
                .padding()
            }
            .background(AppColors.lightGray)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    IconButton(iconName: "square.and.arrow.up", action: {
                        // Share action
                    })
                }
            }
        }
        .sheet(item: $selectedDay) { day in
            DayDetailView(dayPlan: day, city: trip.city)
        }
    }
}

#Preview {
    TripPlanView(
        trip: Trip(
            city: "Алматы",
            budget: Budget(totalBudget: 100000),
            style: .gastronomy,
            startDate: Date(),
            duration: 3
        )
    )
}
