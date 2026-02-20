//
//  IconButton.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct IconButton: View {
    let iconName: String
    let action: () -> Void
    var color: Color = AppColors.deepPurple
    
    var body: some View {
        Button(action: action) {
            Image(systemName: iconName)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 44, height: 44)
                .background(color.opacity(0.1))
                .clipShape(Circle())
        }
    }
}

#Preview {
    HStack {
        IconButton(iconName: "heart.fill", action: {})
        IconButton(iconName: "share", action: {})
        IconButton(iconName: "bookmark.fill", action: {})
    }
    .padding()
}
