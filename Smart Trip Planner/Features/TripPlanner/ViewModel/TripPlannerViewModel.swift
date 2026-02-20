//
//  TripPlannerViewModel.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation
import SwiftUI

class TripPlannerViewModel: ObservableObject {
    @Published var isGenerating = false
    @Published var generatedTrip: Trip?
    @Published var errorMessage: String?
    
    private let tripGenerator = TripGeneratorService.shared
    
    func generateTrip(
        city: String,
        budget: Double,
        style: TravelStyle,
        startDate: Date,
        duration: Int
    ) {
        isGenerating = true
        errorMessage = nil
        
        Task {
            do {
                let trip = await tripGenerator.generateTrip(
                    city: city,
                    budget: budget,
                    style: style,
                    startDate: startDate,
                    duration: duration
                )
                
                await MainActor.run {
                    self.generatedTrip = trip
                    self.isGenerating = false
                    LocalStorageService.shared.saveTrip(trip)
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.isGenerating = false
                }
            }
        }
    }
    
    func saveTrip() {
        guard var trip = generatedTrip else { return }
        LocalStorageService.shared.saveTrip(trip)
    }
}
