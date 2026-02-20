//
//  CitySearchField.swift
//  Smart Trip Planner
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct CitySearchField: View {
    @Binding var text: String
    let placeholder: String
    var cities: [String] = []
    var onCitySelected: ((String) -> Void)?
    
    @State private var isShowingSuggestions = false
    
    var filteredCities: [String] {
        if text.isEmpty {
            return cities.prefix(5).map { $0 }
        }
        return cities.filter { $0.localizedCaseInsensitiveContains(text) }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(AppColors.secondaryText)
                
                TextField(placeholder, text: $text)
                    .onChange(of: text) { _, _ in
                        isShowingSuggestions = !text.isEmpty
                    }
            }
            .padding()
            .background(AppColors.lightGray)
            .cornerRadius(12)
            
            if isShowingSuggestions && !filteredCities.isEmpty {
                VStack(alignment: .leading, spacing: 0) {
                    ForEach(filteredCities.prefix(5), id: \.self) { city in
                        Button(action: {
                            text = city
                            isShowingSuggestions = false
                            onCitySelected?(city)
                        }) {
                            HStack {
                                Image(systemName: "mappin.circle.fill")
                                    .foregroundColor(AppColors.deepPurple)
                                Text(city)
                                    .foregroundColor(AppColors.darkText)
                                Spacer()
                            }
                            .padding()
                        }
                    }
                }
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
            }
        }
    }
}

#Preview {
    CitySearchField(
        text: .constant(""),
        placeholder: "Выберите город",
        cities: ["Алматы", "Астана", "Шымкент", "Актобе", "Караганда"]
    )
    .padding()
}
