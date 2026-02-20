//
//  FavoritesViewModel.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation
import SwiftUI

class FavoritesViewModel: ObservableObject {
    @Published var savedTrips: [Trip] = []
    @Published var favoritePlaces: [Place] = []
    
    init() {
        loadData()
    }
    
    func loadData() {
        savedTrips = LocalStorageService.shared.loadTrips()
    }
    
    func deleteTrip(_ trip: Trip) {
        LocalStorageService.shared.deleteTrip(trip.id)
        loadData()
    }
}
