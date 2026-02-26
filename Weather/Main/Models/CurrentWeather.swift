//
//  CurrentWeather.swift
//  Weather
//
//  Created by Tigran Garibyan on 24.02.2026.
//

struct CurrentWeather: Equatable {
    let temp: String
    let tempFeels: String
    let description: String
    let humidity: String
    let wind: String
    
    init(
        temp: String,
        tempFeels: String,
        description: String,
        humidity: String,
        wind: String
    ) {
        self.temp = temp
        self.tempFeels = tempFeels
        self.description = description
        self.humidity = humidity
        self.wind = wind
    }
    
    init(dto: CurrentDTO) {
        self.temp = dto.temp != nil ? String(format: "%.1f°", dto.temp!) : ""
        self.tempFeels = dto.feelslikeC != nil ? String(format: "Ощущается как %.1f°", dto.feelslikeC!) : ""
        self.description = dto.condition?.text ?? ""
        self.humidity = dto.humidity != nil ? String(format: "Влажность %d%%", dto.humidity!) : ""
        self.wind = dto.windKph != nil ? String(format: "Скорость ветра %.1f м/с", dto.windKph! / 3.6) : ""
    }
}
