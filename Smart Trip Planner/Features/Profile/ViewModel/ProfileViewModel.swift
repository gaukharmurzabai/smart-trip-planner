//
//  ProfileViewModel.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation
import SwiftUI

class ProfileViewModel: ObservableObject {
    @Published var user: User?
    @Published var allTrips: [Trip] = []
    
    init() {
        loadUser()
        loadTrips()
    }
    
    func loadUser() {
        user = LocalStorageService.shared.loadUser() ?? User(name: "Пользователь", email: "")
    }
    
    func loadTrips() {
        allTrips = LocalStorageService.shared.loadTrips()
    }
    
    var totalSpent: Double {
        allTrips.reduce(0) { $0 + $1.totalEstimatedCost }
    }
    
    var tripsCount: Int {
        allTrips.count
    }
}
