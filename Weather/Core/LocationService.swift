//
//  LocationService.swift
//  Weather
//
//  Created by Tigran Garibyan on 20.02.2026.
//

import Foundation
import CoreLocation

protocol ILocationService {
    func requestLocation()
    var currentLocation: ((CLLocation?) -> ())? { get set }
}

final class LocationService: NSObject {
    
    // MARK: - Private properties
    
    private let locationManager = CLLocationManager()
    
    // MARK: - Public properties
    
    var currentLocation: ((CLLocation?) -> ())?
    
    // MARK: - Init
    
    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
    }
}

// MARK: - ILocationService

extension LocationService: ILocationService {
    func requestLocation() {
        locationManager.requestWhenInUseAuthorization()
    }
}

// MARK: - CLLocationManagerDelegate

extension LocationService: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .notDetermined:
            break
        default:
            currentLocation?(manager.location)
        }
    }
}
