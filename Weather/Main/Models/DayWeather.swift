//
//  DayWeather.swift
//  Weather
//
//  Created by Tigran Garibyan on 25.02.2026.
//

struct DayWeather: Equatable {
    let maxTemp: String
    let minTemp: String
    let conditionIcon: String?
    let date: String
    
    init(
        maxTemp: String,
        minTemp: String,
        conditionIcon: String,
        date: String
    ) {
        self.maxTemp = maxTemp
        self.minTemp = minTemp
        self.conditionIcon = conditionIcon
        self.date = date
    }
    
    init (dto: ForecastDayDto) {
        self.maxTemp = dto.day?.maxTemp != nil ? String(format: "%.1f°", dto.day!.maxTemp!) : ""
        self.minTemp = dto.day?.minTemp != nil ? String(format: "%.1f°", dto.day!.minTemp!) : ""
        self.conditionIcon = dto.day?.condition?.icon
        self.date = dto.date ?? ""
    }
}
