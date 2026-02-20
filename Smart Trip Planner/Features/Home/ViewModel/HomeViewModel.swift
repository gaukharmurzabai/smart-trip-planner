//
//  HomeViewModel.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation
import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var selectedCity: String = ""
    @Published var budget: Double = 100000
    @Published var selectedStyle: TravelStyle?
    @Published var startDate: Date = Date()
    @Published var duration: Int = 3
    @Published var recentTrips: [Trip] = []
    
    let popularCities = ["Алматы", "Астана", "Шымкент", "Актобе", "Караганда"]
    
    init() {
        loadRecentTrips()
    }
    
    func loadRecentTrips() {
        recentTrips = LocalStorageService.shared.loadTrips().suffix(3).reversed()
    }
    
    var canGenerateTrip: Bool {
        !selectedCity.isEmpty && selectedStyle != nil
    }
}
