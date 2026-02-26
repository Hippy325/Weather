//
//  Coordinates.swift
//  Weather
//
//  Created by Tigran Garibyan on 22.02.2026.
//

import CoreLocation

struct Coordinates: Equatable {
    let lat: Double
    let lon: Double
    
    init(lat: Double, lon: Double) {
        self.lat = lat
        self.lon = lon
    }
    
    init(location: CLLocation) {
        lat = Double(location.coordinate.latitude)
        lon = Double(location.coordinate.longitude)
    }
}
