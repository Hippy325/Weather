//
//  MainViewControllerAssembly.swift
//  Weather
//
//  Created by Tigran Garibyan on 20.02.2026.
//

import UIKit
import SwiftLazy

protocol IMainViewControllerAssembly {
    func assembly() -> UIViewController
}

final class MainViewControllerAssembly: IMainViewControllerAssembly {
    
    // MARK: - Private properties
    
    private let locationService: ILocationService
    private let weatherService: IWeatherService
    
    // MARK: - Init
    
    init(
        locationService: ILocationService,
        weatherService: IWeatherService
    ) {
        self.locationService = locationService
        self.weatherService = weatherService
    }
    
    // MARK: - Public methods
    
    func assembly() -> UIViewController {
        let viewModel = MainViewModel(
            locatinService: locationService,
            weatherService: weatherService
        )
        let viewController = MainViewController(
            viewModel: viewModel
        )
        return viewController
    }
}
