//
//  Hour.swift
//  Weather
//
//  Created by Tigran Garibyan on 25.02.2026.
//

import Foundation

struct Hour: Equatable {
    let time: String
    let temp: String
    let conditionIcon: String?
    
    private let hourDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.timeZone = .current
        return formatter
    }()
    
    var date: Date? {
        hourDateFormatter.date(from: time)
    }
    
    init(
        time: String,
        temp: String,
        conditionIcon: String?
    ) {
        self.temp = temp
        self.time = time
        self.conditionIcon = conditionIcon
    }
    
    init (dto: ForecastDayHourDto) {
        self.temp = dto.temp != nil ? String(format: "%.1f°", dto.temp!) : ""
        self.time = dto.time ?? ""
        self.conditionIcon = dto.condition?.icon
    }
}
