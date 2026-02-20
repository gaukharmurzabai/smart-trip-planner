//
//  TripGeneratorService.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation

class TripGeneratorService {
    static let shared = TripGeneratorService()
    
    private init() {}
    
    func generateTrip(
        city: String,
        budget: Double,
        style: TravelStyle,
        startDate: Date,
        duration: Int
    ) async -> Trip {
        // Simulate API call delay
        try? await Task.sleep(nanoseconds: 2_000_000_000) // 2 seconds
        
        let distribution = style.budgetDistribution
        let budgetBreakdown = BudgetBreakdown(
            food: budget * distribution.food,
            transport: budget * distribution.transport,
            hotel: budget * distribution.hotel,
            activities: budget * distribution.activities
        )
        
        var trip = Trip(
            city: city,
            budget: Budget(totalBudget: budget, breakdown: budgetBreakdown),
            style: style,
            startDate: startDate,
            duration: duration
        )
        
        // Generate day plans
        var dayPlans: [DayPlan] = []
        for dayNumber in 1...duration {
            var dayPlan = DayPlan(dayNumber: dayNumber)
            
            // Generate places for this day based on style
            let places = generatePlacesForDay(
                dayNumber: dayNumber,
                city: city,
                style: style,
                budget: budgetBreakdown,
                duration: duration
            )
            
            for place in places {
                dayPlan.addPlace(place)
            }
            
            dayPlans.append(dayPlan)
        }
        
        trip.days = dayPlans
        
        return trip
    }
    
    private func generatePlacesForDay(
        dayNumber: Int,
        city: String,
        style: TravelStyle,
        budget: BudgetBreakdown,
        duration: Int
    ) -> [Place] {
        var places: [Place] = []
        
        // Hotel (only for first day)
        if dayNumber == 1 {
            let hotelCost = budget.hotel / Double(duration)
            places.append(Place(
                id: UUID().uuidString,
                name: "Отель \(city)",
                description: "Комфортабельный отель в центре города",
                category: .hotel,
                coordinates: getCityCoordinates(city),
                estimatedCost: hotelCost,
                imageURL: nil,
                openingHours: "14:00 - 12:00",
                address: "Центр города"
            ))
        }
        
        // Breakfast
        let breakfastCost = (budget.food / Double(duration)) * 0.3
        places.append(Place(
            id: UUID().uuidString,
            name: "Завтрак в \(city)",
            description: "Традиционный завтрак",
            category: .restaurant,
            coordinates: getCityCoordinates(city),
            estimatedCost: breakfastCost,
            imageURL: nil,
            openingHours: "08:00 - 11:00",
            address: nil
        ))
        
        // Activities based on style
        let activityCost = (budget.activities / Double(duration))
        switch style {
        case .relax:
            places.append(Place(
                id: UUID().uuidString,
                name: "Спа-центр",
                description: "Релаксация и массаж",
                category: .spa,
                coordinates: getCityCoordinates(city),
                estimatedCost: activityCost * 0.6,
                imageURL: nil,
                openingHours: "10:00 - 22:00",
                address: nil
            ))
            places.append(Place(
                id: UUID().uuidString,
                name: "Парк отдыха",
                description: "Прогулка по парку",
                category: .attraction,
                coordinates: getCityCoordinates(city),
                estimatedCost: activityCost * 0.4,
                imageURL: nil,
                openingHours: nil,
                address: nil
            ))
            
        case .active:
            places.append(Place(
                id: UUID().uuidString,
                name: "Экскурсия по городу",
                description: "Пешеходная экскурсия",
                category: .activity,
                coordinates: getCityCoordinates(city),
                estimatedCost: activityCost * 0.5,
                imageURL: nil,
                openingHours: "09:00 - 18:00",
                address: nil
            ))
            places.append(Place(
                id: UUID().uuidString,
                name: "Активный отдых",
                description: "Спортивные активности",
                category: .activity,
                coordinates: getCityCoordinates(city),
                estimatedCost: activityCost * 0.5,
                imageURL: nil,
                openingHours: nil,
                address: nil
            ))
            
        case .gastronomy:
            places.append(Place(
                id: UUID().uuidString,
                name: "Ресторан \(city)",
                description: "Лучшие блюда местной кухни",
                category: .restaurant,
                coordinates: getCityCoordinates(city),
                estimatedCost: activityCost * 0.5,
                imageURL: nil,
                openingHours: "12:00 - 23:00",
                address: nil
            ))
            places.append(Place(
                id: UUID().uuidString,
                name: "Кулинарный мастер-класс",
                description: "Учимся готовить местные блюда",
                category: .activity,
                coordinates: getCityCoordinates(city),
                estimatedCost: activityCost * 0.5,
                imageURL: nil,
                openingHours: "15:00 - 18:00",
                address: nil
            ))
            
        case .luxury:
            places.append(Place(
                id: UUID().uuidString,
                name: "Премиум ресторан",
                description: "Высокая кухня",
                category: .restaurant,
                coordinates: getCityCoordinates(city),
                estimatedCost: activityCost * 0.6,
                imageURL: nil,
                openingHours: "19:00 - 23:00",
                address: nil
            ))
            places.append(Place(
                id: UUID().uuidString,
                name: "VIP экскурсия",
                description: "Эксклюзивная программа",
                category: .activity,
                coordinates: getCityCoordinates(city),
                estimatedCost: activityCost * 0.4,
                imageURL: nil,
                openingHours: nil,
                address: nil
            ))
        }
        
        // Lunch
        let lunchCost = (budget.food / Double(duration)) * 0.4
        places.append(Place(
            id: UUID().uuidString,
            name: "Обед",
            description: "Обед в кафе",
            category: .restaurant,
            coordinates: getCityCoordinates(city),
            estimatedCost: lunchCost,
            imageURL: nil,
            openingHours: "12:00 - 15:00",
            address: nil
        ))
        
        // Dinner
        let dinnerCost = (budget.food / Double(duration)) * 0.3
        places.append(Place(
            id: UUID().uuidString,
            name: "Ужин",
            description: "Ужин в ресторане",
            category: .restaurant,
            coordinates: getCityCoordinates(city),
            estimatedCost: dinnerCost,
            imageURL: nil,
            openingHours: "18:00 - 22:00",
            address: nil
        ))
        
        // Transport
        let transportCost = budget.transport / Double(duration)
        places.append(Place(
            id: UUID().uuidString,
            name: "Транспорт",
            description: "Перемещения по городу",
            category: .transport,
            coordinates: getCityCoordinates(city),
            estimatedCost: transportCost,
            imageURL: nil,
            openingHours: nil,
            address: nil
        ))
        
        return places
    }
    
    private func getCityCoordinates(_ city: String) -> Coordinates {
        // Mock coordinates for popular cities
        let coordinates: [String: Coordinates] = [
            "Алматы": Coordinates(latitude: 43.2220, longitude: 76.8512),
            "Астана": Coordinates(latitude: 51.1694, longitude: 71.4491),
            "Шымкент": Coordinates(latitude: 42.3419, longitude: 69.5901),
            "Актобе": Coordinates(latitude: 50.2833, longitude: 57.1667),
            "Караганда": Coordinates(latitude: 49.8014, longitude: 73.1025)
        ]
        
        return coordinates[city] ?? Coordinates(latitude: 51.1694, longitude: 71.4491)
    }
}
