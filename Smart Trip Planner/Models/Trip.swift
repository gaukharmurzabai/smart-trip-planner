//
//  Trip.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation

struct Trip: Identifiable, Codable {
    let id: String
    let city: String
    var budget: Budget
    let style: TravelStyle
    let startDate: Date
    let duration: Int
    var days: [DayPlan]
    var totalEstimatedCost: Double {
        days.reduce(0) { $0 + $1.estimatedCost }
    }
    var createdAt: Date
    
    init(
        id: String = UUID().uuidString,
        city: String,
        budget: Budget,
        style: TravelStyle,
        startDate: Date,
        duration: Int,
        days: [DayPlan] = [],
        createdAt: Date = Date()
    ) {
        self.id = id
        self.city = city
        self.budget = budget
        self.style = style
        self.startDate = startDate
        self.duration = duration
        self.days = days
        self.createdAt = createdAt
    }
}
