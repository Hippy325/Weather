//
//  CurrentDTO.swift
//  Weather
//
//  Created by Tigran Garibyan on 23.02.2026.
//

struct CurrentDTO: Codable {
    let temp: Double?
    let condition: ConditionDTO?
    let windKph: Double?
    let humidity: Int?
    let cloud: Int?
    let feelslikeC: Double?
    
    enum CodingKeys: String, CodingKey {
        case temp = "temp_c"
        case windKph = "wind_kph"
        case condition
        case humidity
        case cloud
        case feelslikeC = "feelslike_c"
    }
}
