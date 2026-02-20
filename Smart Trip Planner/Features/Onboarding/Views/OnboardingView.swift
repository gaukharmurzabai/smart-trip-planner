//
//  OnboardingView.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct OnboardingView: View {
    @StateObject private var viewModel = OnboardingViewModel()
    @Binding var isOnboardingComplete: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            TabView(selection: $viewModel.currentPage) {
                OnboardingPageView(
                    title: "Добро пожаловать!",
                    description: "Планируйте идеальные путешествия с помощью искусственного интеллекта",
                    icon: "airplane.departure",
                    pageIndex: 0
                )
                .tag(0)
                
                OnboardingPageView(
                    title: "Выберите стиль",
                    description: "Релакс, активный отдых, гастрономия или люкс - мы подберем лучшие места",
                    icon: "sparkles",
                    pageIndex: 1
                )
                .tag(1)
                
                OnboardingPageView(
                    title: "Персонализация",
                    description: "Укажите ваш бюджет и даты, и мы создадим идеальный маршрут",
                    icon: "person.crop.circle.badge.checkmark",
                    pageIndex: 2,
                    showTextField: true,
                    userName: $viewModel.userName
                )
                .tag(2)
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            
            OnboardingFooter(
                currentPage: viewModel.currentPage,
                totalPages: viewModel.totalPages,
                onNext: {
                    if viewModel.currentPage == viewModel.totalPages - 1 {
                        viewModel.completeOnboarding()
                        isOnboardingComplete = true
                    } else {
                        viewModel.nextPage()
                    }
                }
            )
        }
        .background(
            LinearGradient(
                colors: [AppColors.softLavender, Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }
}

struct OnboardingPageView: View {
    let title: String
    let description: String
    let icon: String
    let pageIndex: Int
    var showTextField: Bool = false
    @Binding var userName: String
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            Image(systemName: icon)
                .font(.system(size: 80))
                .foregroundColor(AppColors.deepPurple)
            
            VStack(spacing: 16) {
                Text(title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(AppColors.darkText)
                    .multilineTextAlignment(.center)
                
                Text(description)
                    .font(.body)
                    .foregroundColor(AppColors.secondaryText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            if showTextField {
                TextField("Ваше имя", text: $userName)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 40)
            }
            
            Spacer()
        }
    }
}

struct OnboardingFooter: View {
    let currentPage: Int
    let totalPages: Int
    let onNext: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            HStack(spacing: 8) {
                ForEach(0..<totalPages, id: \.self) { index in
                    Circle()
                        .fill(index == currentPage ? AppColors.deepPurple : AppColors.lightGray)
                        .frame(width: 8, height: 8)
                }
            }
            
            PrimaryButton(
                title: currentPage == totalPages - 1 ? "Начать планирование" : "Далее",
                action: onNext
            )
            .padding(.horizontal)
        }
        .padding(.vertical, 30)
        .background(Color.white)
    }
}

#Preview {
    OnboardingView(isOnboardingComplete: .constant(false))
}
