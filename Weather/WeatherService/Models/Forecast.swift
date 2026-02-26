//
//  Forecast.swift
//  Weather
//
//  Created by Tigran Garibyan on 25.02.2026.
//

struct ForecastDto: Codable {
    let forecastday: [ForecastDayDto]
}


struct ForecastDayDto: Codable {
    let date: String?
    let day: ForecastDayItemDto?
    let astro: ForecastDayAstroDto?
    let hour: [ForecastDayHourDto]
}

struct ForecastDayItemDto: Codable {
    let maxTemp: Double?
    let minTemp: Double?
    let condition: ConditionDTO?
    
    enum CodingKeys: String, CodingKey {
        case maxTemp = "maxtemp_c"
        case minTemp = "mintemp_c"
        case condition
    }
}

struct ForecastDayAstroDto: Codable {
    let sunrise: String?
    let sunset: String?
}

struct ForecastDayHourDto: Codable {
    let time: String?
    let temp: Double?
    let condition: ConditionDTO?
    
    enum CodingKeys: String, CodingKey {
        case temp = "temp_c"
        case time
        case condition
    }
}
