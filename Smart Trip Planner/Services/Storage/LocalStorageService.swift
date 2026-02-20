//
//  LocalStorageService.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation

class LocalStorageService {
    static let shared = LocalStorageService()
    
    private let userDefaults = UserDefaults.standard
    private let tripsKey = "saved_trips"
    private let userKey = "current_user"
    
    private init() {}
    
    // MARK: - User
    
    func saveUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            userDefaults.set(encoded, forKey: userKey)
        }
    }
    
    func loadUser() -> User? {
        guard let data = userDefaults.data(forKey: userKey),
              let user = try? JSONDecoder().decode(User.self, from: data) else {
            return nil
        }
        return user
    }
    
    // MARK: - Trips
    
    func saveTrip(_ trip: Trip) {
        var trips = loadTrips()
        if let index = trips.firstIndex(where: { $0.id == trip.id }) {
            trips[index] = trip
        } else {
            trips.append(trip)
        }
        saveTrips(trips)
    }
    
    func loadTrips() -> [Trip] {
        guard let data = userDefaults.data(forKey: tripsKey),
              let trips = try? JSONDecoder().decode([Trip].self, from: data) else {
            return []
        }
        return trips
    }
    
    func deleteTrip(_ tripId: String) {
        var trips = loadTrips()
        trips.removeAll { $0.id == tripId }
        saveTrips(trips)
    }
    
    private func saveTrips(_ trips: [Trip]) {
        if let encoded = try? JSONEncoder().encode(trips) {
            userDefaults.set(encoded, forKey: tripsKey)
        }
    }
}
