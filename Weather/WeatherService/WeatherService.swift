//
//  WeatherService.swift
//  Weather
//
//  Created by Tigran Garibyan on 23.02.2026.
//

import Foundation
import Combine

protocol IWeatherService {
    func loadCurrentWeather(
        coordinates: Coordinates
    ) -> AnyPublisher<WeatherResponse, WeatherError>
    func loadFutureWeather(
        coordinates: Coordinates
    ) -> AnyPublisher<WeatherResponse, WeatherError>
}

final class WeatherService: IWeatherService {
    
    // MARK: - Private properties
    
    private let session: URLSession
    private let decoder: JSONDecoder
    
    // MARK: - Init
    
    init(
        session: URLSession = .shared,
        decoder: JSONDecoder = .init()
    ) {
        self.session = session
        self.decoder = decoder
    }
    
    // MARK: - Public methods
    
    func loadCurrentWeather(
        coordinates: Coordinates
    ) -> AnyPublisher<WeatherResponse, WeatherError> {
        do {
            let url = try buildURL(coordinates: coordinates)
            print("Request URL:", url.absoluteString)
            return session.dataTaskPublisher(for: url)
                .handleEvents(receiveOutput: { output in
                    if let response = output.response as? HTTPURLResponse {
                        print("Status Code:", response.statusCode)
                    }
                    if let jsonString = String(data: output.data, encoding: .utf8) {
                        print("Response Body:", jsonString)
                    }
                })
                .map(\.data)
                .decode(type: WeatherResponse.self, decoder: decoder)
                .mapError { self.handeling(error: $0) }
                .eraseToAnyPublisher()
            
        } catch {
            return Fail(error: handeling(error: error))
                .eraseToAnyPublisher()
        }
    }
    
    func loadFutureWeather(
        coordinates: Coordinates
    ) -> AnyPublisher<WeatherResponse, WeatherError> {
        do {
            let url = try buildURL(coordinates: coordinates, "3")
            print("Request URL:", url.absoluteString)
            return session.dataTaskPublisher(for: url)
                .handleEvents(receiveOutput: { output in
                    if let response = output.response as? HTTPURLResponse {
                        print("Status Code:", response.statusCode)
                    }
                })
                .map(\.data)
                .decode(type: WeatherResponse.self, decoder: decoder)
                .mapError { self.handeling(error: $0) }
                .eraseToAnyPublisher()
            
        } catch {
            return Fail(error: handeling(error: error))
                .eraseToAnyPublisher()
        }
    }
    
    // MARK: - Private methods
    
    private func buildURL(
        coordinates: Coordinates,
        _ days: String? = nil
    ) throws -> URL {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.weatherapi.com"
        components.path = "/v1/current.json"
        
        components.queryItems = [
            URLQueryItem(name: "key", value: "fa8b3df74d4042b9aa7135114252304"),
            URLQueryItem(name: "q", value: "\(coordinates.lat),\(coordinates.lon)"),
        ]
        
        if let days = days {
            components.path = "/v1/forecast.json"
            components.queryItems?.append(URLQueryItem(name: "days", value: days))
        }
        
        guard let url = components.url else {
            throw WeatherError.invalidURL
        }
        return url
    }
    
    private func handeling(error: Error) -> WeatherError {
        if let weatherError = error as? WeatherError {
            return weatherError
        }
        if let urlError = error as? URLError {
            if urlError.code == .notConnectedToInternet {
                return .noInternet
            } else {
                return .custom(urlError.localizedDescription)
            }
        }
        
        if error is DecodingError {
            return .decodingError
        }
        return .custom(error.localizedDescription)
    }
}
