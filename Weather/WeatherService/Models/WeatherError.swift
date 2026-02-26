//
//  WeatherError.swift
//  Weather
//
//  Created by Tigran Garibyan on 26.02.2026.
//

enum WeatherError: Error {
    case invalidURL
    case decodingError
    case noInternet
    case custom(String)
    
    var message: String {
        switch self {
        case .invalidURL:
            return "Некорректный URL"
        case .decodingError:
            return "Ошибка обработки данных"
        case .noInternet:
            return "Нет подключения к интернету"
        case .custom(let message):
            return message
        }
    }
}
