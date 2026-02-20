//
//  GradientLoader.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct GradientLoader: View {
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            // Animated gradient background
            LinearGradient(
                colors: [
                    AppColors.deepPurple.opacity(0.3),
                    AppColors.lightViolet.opacity(0.5),
                    AppColors.deepPurple.opacity(0.3)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 24) {
                // Animated circles
                ZStack {
                    Circle()
                        .fill(AppColors.deepPurple.opacity(0.2))
                        .frame(width: 120, height: 120)
                        .scaleEffect(isAnimating ? 1.2 : 1.0)
                        .opacity(isAnimating ? 0.5 : 1.0)
                    
                    Circle()
                        .fill(AppColors.lightViolet.opacity(0.3))
                        .frame(width: 100, height: 100)
                        .scaleEffect(isAnimating ? 1.1 : 1.0)
                        .opacity(isAnimating ? 0.7 : 1.0)
                    
                    Circle()
                        .fill(AppColors.deepPurple)
                        .frame(width: 80, height: 80)
                        .overlay(
                            Image(systemName: "airplane.departure")
                                .font(.system(size: 32))
                                .foregroundColor(.white)
                        )
                }
                
                Text("Подбираем лучшие места для вас...")
                    .font(.headline)
                    .foregroundColor(AppColors.darkText)
                    .multilineTextAlignment(.center)
                
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: AppColors.deepPurple))
                    .scaleEffect(1.5)
            }
        }
        .onAppear {
            withAnimation(
                Animation.easeInOut(duration: 1.5)
                    .repeatForever(autoreverses: true)
            ) {
                isAnimating = true
            }
        }
    }
}

#Preview {
    GradientLoader()
}
