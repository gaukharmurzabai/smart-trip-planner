//
//  OnboardingViewModel.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import Foundation
import SwiftUI

class OnboardingViewModel: ObservableObject {
    @Published var currentPage = 0
    @Published var userName = ""
    
    let totalPages = 3
    
    func nextPage() {
        if currentPage < totalPages - 1 {
            currentPage += 1
        }
    }
    
    func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: "hasCompletedOnboarding")
        if !userName.isEmpty {
            let user = User(name: userName, email: "")
            LocalStorageService.shared.saveUser(user)
        }
    }
}
