//
//  User.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation

struct User: Codable {
    let id: String
    var name: String
    var email: String
    var savedTrips: [String] // Trip IDs
    var totalSpent: Double
    var favoritePlaces: [String] // Place IDs
    
    init(
        id: String = UUID().uuidString,
        name: String,
        email: String,
        savedTrips: [String] = [],
        totalSpent: Double = 0,
        favoritePlaces: [String] = []
    ) {
        self.id = id
        self.name = name
        self.email = email
        self.savedTrips = savedTrips
        self.totalSpent = totalSpent
        self.favoritePlaces = favoritePlaces
    }
}
