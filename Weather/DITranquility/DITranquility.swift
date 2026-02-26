//
//  DITranquility.swift
//  Weather
//
//  Created by Tigran Garibyan on 20.02.2026.
//

import DITranquillity
import Foundation

final class DITranquility: DIFramework {
    static func load(container: DITranquillity.DIContainer) {
        container.register(MainViewModel.init)
            .as(IMainViewModel.self)
        container.register(MainViewControllerAssembly.init)
            .as(IMainViewControllerAssembly.self)
        container.register(LocationService.init)
            .as(ILocationService.self)
        container.register(WeatherService.init)
            .as(IWeatherService.self)
        container.register { URLSession.shared }
            .as(URLSession.self)
            .lifetime(.objectGraph)
        container.register { JSONDecoder.init() }
            .as(JSONDecoder.self)
            .lifetime(.objectGraph)
    }
}
