//
//  BudgetSummaryCard.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct BudgetSummaryCard: View {
    let budget: Budget
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Бюджет поездки")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(AppColors.darkText)
            
            HStack {
                VStack(alignment: .leading) {
                    Text("Общий бюджет")
                        .font(.subheadline)
                        .foregroundColor(AppColors.secondaryText)
                    Text(budget.totalBudget.formattedCurrency())
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(AppColors.darkText)
                }
                
                Spacer()
                
                VStack(alignment: .trailing) {
                    Text("Осталось")
                        .font(.subheadline)
                        .foregroundColor(AppColors.secondaryText)
                    Text(budget.remaining.formattedCurrency())
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(budget.remaining > 0 ? AppColors.deepPurple : .red)
                }
            }
            
            VStack(spacing: 8) {
                BudgetRow(label: "Отель", amount: budget.breakdown.hotel, total: budget.totalBudget)
                BudgetRow(label: "Еда", amount: budget.breakdown.food, total: budget.totalBudget)
                BudgetRow(label: "Активности", amount: budget.breakdown.activities, total: budget.totalBudget)
                BudgetRow(label: "Транспорт", amount: budget.breakdown.transport, total: budget.totalBudget)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

struct BudgetRow: View {
    let label: String
    let amount: Double
    let total: Double
    
    var percentage: Double {
        total > 0 ? (amount / total) * 100 : 0
    }
    
    var body: some View {
        VStack(spacing: 4) {
            HStack {
                Text(label)
                    .font(.subheadline)
                    .foregroundColor(AppColors.darkText)
                
                Spacer()
                
                Text(amount.formattedCompactCurrency())
                    .font(.subheadline)
                    .foregroundColor(AppColors.secondaryText)
                
                Text("\(Int(percentage))%")
                    .font(.caption)
                    .foregroundColor(AppColors.deepPurple)
                    .frame(width: 40, alignment: .trailing)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(AppColors.lightGray)
                        .frame(height: 6)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(AppColors.deepPurple)
                        .frame(width: geometry.size.width * (percentage / 100), height: 6)
                }
            }
            .frame(height: 6)
        }
    }
}

#Preview {
    BudgetSummaryCard(
        budget: Budget(
            totalBudget: 100000,
            breakdown: BudgetBreakdown(
                food: 40000,
                transport: 10000,
                hotel: 30000,
                activities: 20000
            )
        )
    )
    .padding()
}
