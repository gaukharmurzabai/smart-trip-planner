//
//  AppTabBar.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct AppTabBar: View {
    @Binding var selectedTab: TabItem
    
    enum TabItem: Int {
        case home = 0
        case favorites = 1
        case profile = 2
        
        var icon: String {
            switch self {
            case .home: return "house.fill"
            case .favorites: return "heart.fill"
            case .profile: return "person.fill"
            }
        }
        
        var title: String {
            switch self {
            case .home: return "Главная"
            case .favorites: return "Избранное"
            case .profile: return "Профиль"
            }
        }
    }
    
    var body: some View {
        HStack {
            ForEach([TabItem.home, TabItem.favorites, TabItem.profile], id: \.rawValue) { tab in
                Button(action: {
                    selectedTab = tab
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: tab.icon)
                            .font(.system(size: 24))
                            .foregroundColor(selectedTab == tab ? AppColors.deepPurple : AppColors.secondaryText)
                        
                        Text(tab.title)
                            .font(.caption)
                            .foregroundColor(selectedTab == tab ? AppColors.deepPurple : AppColors.secondaryText)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .frame(height: 60)
        .background(Color.white)
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: -2)
    }
}

#Preview {
    AppTabBar(selectedTab: .constant(.home))
}
