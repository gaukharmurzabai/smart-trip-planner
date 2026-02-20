//
//  Place.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation
import CoreLocation

struct Place: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let description: String
    let category: PlaceCategory
    let coordinates: Coordinates
    let estimatedCost: Double
    let imageURL: String?
    let openingHours: String?
    let address: String?
    
    enum PlaceCategory: String, Codable {
        case restaurant
        case hotel
        case attraction
        case activity
        case transport
        case spa
        case shopping
    }
}

struct Coordinates: Codable, Hashable {
    let latitude: Double
    let longitude: Double
    
    var location: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
