//
//  WeatherResponse.swift
//  Weather
//
//  Created by Tigran Garibyan on 23.02.2026.
//

import Foundation

struct WeatherResponse: Codable {
    let location: LocationDTO?
    let current: CurrentDTO?
    let forecast: ForecastDto?
}
