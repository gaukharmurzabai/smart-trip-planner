//
//  DayPlan.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation

struct DayPlan: Identifiable, Codable, Hashable {
    let id: String
    let dayNumber: Int
    var places: [Place]
    var estimatedCost: Double
    
    init(id: String = UUID().uuidString, dayNumber: Int, places: [Place] = [], estimatedCost: Double = 0) {
        self.id = id
        self.dayNumber = dayNumber
        self.places = places
        self.estimatedCost = estimatedCost
    }
    
    mutating func addPlace(_ place: Place) {
        places.append(place)
        estimatedCost += place.estimatedCost
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func == (lhs: DayPlan, rhs: DayPlan) -> Bool {
        lhs.id == rhs.id
    }
}
