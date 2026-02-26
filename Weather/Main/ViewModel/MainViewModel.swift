//
//  MainViewModel.swift
//  Weather
//
//  Created by Tigran Garibyan on 20.02.2026.
//

import Combine
import Foundation

protocol IMainViewModel {
    func send(_ event: MainViewModel.Event)
    var statePublisher: Published<MainViewModel.State>.Publisher { get }
}

final class MainViewModel {
    
    // MARK: - State
    
    struct State: Equatable {
        enum State: Equatable {
            case loaded
            case initialLoading
            case requestLocation
            case error(String)
        }
        var state = State.requestLocation
        var currentWeather: CurrentWeather?
        var daysWeather: [DayWeather] = []
        var hourWeather: [HourWeather] = []
        var cityName: String = ""
    }
    
    // MARK: - Event
    
    enum Event: Equatable {
        case onAppear
        case onRestart
    }
    
    // MARK: - Private properties
    
    private var locatinService: ILocationService
    private let weatherService: IWeatherService
    private var coondinates: Coordinates = Coordinates(
        lat: 55.753960,
        lon: 37.620393
    )
    
    @Published private var state = State()
    private var bag = Set<AnyCancellable>()
    
    // MARK: - Init
    
    init(
        locatinService: ILocationService,
        weatherService: IWeatherService
    ) {
        self.locatinService = locatinService
        self.weatherService = weatherService
        sinkOnLocation()
    }
    
    deinit {
        bag.removeAll()
    }
}

// MARK: - Private methods

private extension MainViewModel {
    func sinkOnLocation() {
        locatinService.currentLocation = { [weak self] location in
            guard let self = self else { return }
            if let location = location {
                coondinates = Coordinates(location: location)
            }
            loading()
        }
    }
    
    private func loading() {
        state.state = .initialLoading
        weatherService.loadFutureWeather(
            coordinates: coondinates
        )
        .sink { [weak self] completion in
            guard let self = self else { return }
            switch completion {
            case .finished:
                break
                
            case .failure(let error):
                state.state = .error(error.message)
            }
        } receiveValue: { [weak self] response in
            guard
                let self = self,
                let dto = response.current
            else { return }
            state.currentWeather = CurrentWeather(dto: dto)
            state.cityName = response.location?.name ?? ""
            state.daysWeather = response.forecast?.forecastday.map { DayWeather(dto: $0) } ?? []
            let currentHour = Date().startOfHour
            let forecastDays = Array(response.forecast?.forecastday.prefix(2) ?? [])
            state.hourWeather = forecastDays
                .flatMap { $0.hour }
                .map { HourWeather.hour(Hour(dto: $0)) }
                .filter({ hourWeather in
                    switch hourWeather {
                    case .hour(let hour):
                        guard let date = hour.date else { return false }
                        return date >= currentHour
                    case .astro(_):
                        return false
                    }
                })
            var count = 0
            for i in 0..<forecastDays.count {
                let sunriseTime = "\(forecastDays[i].date ?? "") \(forecastDays[i].astro?.sunrise ?? "")"
                let sunsetTime = "\(forecastDays[i].date ?? "") \(forecastDays[i].astro?.sunset ?? "")"
                
                let sunriseDate = makeDate(from: sunriseTime)
                let sunsetDate = makeDate(from: sunsetTime)
                
                if let sunriseDate = sunriseDate {
                    let hours = hoursDifference(from: Date(), to: sunriseDate) + 1
                    if hours >= 0 {
                        count += 1
                        state.hourWeather.insert(
                            HourWeather.astro(
                                Astro(
                                    time: timeString(from: sunriseDate),
                                    type: .sunrise
                                )
                            ),
                            at: hours + (count == 1 ? 0: count)
                        )
                    }
                }
                
                if let sunsetDate = sunsetDate {
                    let hours = hoursDifference(from: Date(), to: sunsetDate) + 1
                    if hours >= 0 {
                        count += 1
                        state.hourWeather.insert(
                            HourWeather.astro(
                                Astro(
                                    time: timeString(from: sunsetDate),
                                    type: .sunset
                                )
                            ),
                            at: hours + (count == 1 ? 0: count)
                        )
                    }
                }
            }
                
            state.state = .loaded
        }
        .store(in: &bag)
    }
    
    private func makeDate(from string: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd hh:mm a"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone.current
        return formatter.date(from: string)
    }
    
    private func hoursDifference(from start: Date, to end: Date) -> Int {
        return Calendar.current.dateComponents([.hour], from: start, to: end).hour ?? 0
    }
    
    private func timeString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone.current
        return formatter.string(from: date)
    }
}

// MARK: - IMainViewModel

extension MainViewModel: IMainViewModel {
    var statePublisher: Published<State>.Publisher {
        $state
    }
    
    func send(_ event: Event) {
        switch (state.state, event) {
        case (.requestLocation, _):
            locatinService.requestLocation()
        case (_, .onRestart):
            state.state = .initialLoading
            loading()
        default:
            break
        }
    }
}
