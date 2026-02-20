//
//  DateRangePicker.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct DateRangePicker: View {
    @Binding var startDate: Date
    @Binding var duration: Int
    
    private let minDate = Date()
    private let maxDate = Calendar.current.date(byAdding: .year, value: 1, to: Date()) ?? Date()
    
    var endDate: Date {
        Calendar.current.date(byAdding: .day, value: duration, to: startDate) ?? startDate
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Даты поездки")
                .font(.headline)
                .foregroundColor(AppColors.darkText)
            
            DatePicker(
                "Начало поездки",
                selection: $startDate,
                in: minDate...maxDate,
                displayedComponents: .date
            )
            .datePickerStyle(.compact)
            .accentColor(AppColors.deepPurple)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Длительность: \(duration) дней")
                    .font(.subheadline)
                    .foregroundColor(AppColors.darkText)
                
                HStack(spacing: 12) {
                    ForEach([3, 4, 5], id: \.self) { days in
                        Button(action: {
                            duration = days
                        }) {
                            Text("\(days) дн")
                                .font(.subheadline)
                                .foregroundColor(duration == days ? .white : AppColors.deepPurple)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(duration == days ? AppColors.deepPurple : Color.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(AppColors.deepPurple, lineWidth: duration == days ? 0 : 1)
                                )
                                .cornerRadius(8)
                        }
                    }
                }
            }
            
            Text("Окончание: \(endDate.formattedDate())")
                .font(.caption)
                .foregroundColor(AppColors.secondaryText)
        }
        .padding()
        .background(AppColors.lightGray)
        .cornerRadius(12)
    }
}

#Preview {
    DateRangePicker(startDate: .constant(Date()), duration: .constant(3))
        .padding()
}
