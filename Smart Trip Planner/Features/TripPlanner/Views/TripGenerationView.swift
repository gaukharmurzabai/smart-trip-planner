//
//  TripGenerationView.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct TripGenerationView: View {
    let city: String
    let budget: Double
    let style: TravelStyle
    let startDate: Date
    let duration: Int
    
    @StateObject private var viewModel = TripPlannerViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        Group {
            if viewModel.isGenerating {
                GradientLoader()
            } else if let trip = viewModel.generatedTrip {
                TripPlanView(trip: trip)
            } else {
                GradientLoader()
                    .onAppear {
                        viewModel.generateTrip(
                            city: city,
                            budget: budget,
                            style: style,
                            startDate: startDate,
                            duration: duration
                        )
                    }
            }
        }
    }
}

#Preview {
    TripGenerationView(
        city: "Алматы",
        budget: 100000,
        style: .gastronomy,
        startDate: Date(),
        duration: 3
    )
}
