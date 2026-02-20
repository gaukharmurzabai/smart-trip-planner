//
//  TravelStyle.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation

enum TravelStyle: String, CaseIterable, Codable {
    case relax = "relax"
    case active = "active"
    case gastronomy = "gastronomy"
    case luxury = "luxury"
    
    var displayName: String {
        switch self {
        case .relax:
            return "Релакс"
        case .active:
            return "Активный"
        case .gastronomy:
            return "Гастро"
        case .luxury:
            return "Люкс"
        }
    }
    
    var iconName: String {
        switch self {
        case .relax:
            return "spa"
        case .active:
            return "figure.run"
        case .gastronomy:
            return "fork.knife"
        case .luxury:
            return "crown.fill"
        }
    }
    
    var description: String {
        switch self {
        case .relax:
            return "Спокойный отдых, спа, пляжи"
        case .active:
            return "Экскурсии, спорт, приключения"
        case .gastronomy:
            return "Рестораны, кулинарные туры"
        case .luxury:
            return "Премиум отели и сервисы"
        }
    }
    
    var budgetDistribution: BudgetDistribution {
        switch self {
        case .relax:
            return BudgetDistribution(
                hotel: 0.40,
                food: 0.30,
                activities: 0.20,
                transport: 0.10
            )
        case .active:
            return BudgetDistribution(
                hotel: 0.30,
                food: 0.25,
                activities: 0.35,
                transport: 0.10
            )
        case .gastronomy:
            return BudgetDistribution(
                hotel: 0.30,
                food: 0.40,
                activities: 0.20,
                transport: 0.10
            )
        case .luxury:
            return BudgetDistribution(
                hotel: 0.50,
                food: 0.25,
                activities: 0.15,
                transport: 0.10
            )
        }
    }
}

struct BudgetDistribution {
    let hotel: Double
    let food: Double
    let activities: Double
    let transport: Double
}
