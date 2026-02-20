//
//  Double+Currency.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation

extension Double {
    func formattedCurrency() -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "KZT"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: self)) ?? "\(Int(self)) ₸"
    }
    
    func formattedCompactCurrency() -> String {
        if self >= 1_000_000 {
            return String(format: "%.1fМ ₸", self / 1_000_000)
        } else if self >= 1_000 {
            return String(format: "%.0fК ₸", self / 1_000)
        } else {
            return "\(Int(self)) ₸"
        }
    }
}
