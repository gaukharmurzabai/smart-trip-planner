//
//  Budget.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation

struct Budget: Codable {
    var totalBudget: Double
    var spent: Double
    var remaining: Double {
        totalBudget - spent
    }
    var breakdown: BudgetBreakdown
    
    init(totalBudget: Double, breakdown: BudgetBreakdown = BudgetBreakdown()) {
        self.totalBudget = totalBudget
        self.spent = 0
        self.breakdown = breakdown
    }
    
    mutating func updateSpent(_ amount: Double) {
        spent = min(amount, totalBudget)
    }
}

struct BudgetBreakdown: Codable {
    var food: Double
    var transport: Double
    var hotel: Double
    var activities: Double
    
    init(food: Double = 0, transport: Double = 0, hotel: Double = 0, activities: Double = 0) {
        self.food = food
        self.transport = transport
        self.hotel = hotel
        self.activities = activities
    }
    
    var total: Double {
        food + transport + hotel + activities
    }
}
