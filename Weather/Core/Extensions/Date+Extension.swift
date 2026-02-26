//
//  Date+Extension.swift
//  Weather
//
//  Created by Tigran Garibyan on 25.02.2026.
//

import Foundation

extension Date {
    var startOfHour: Date {
        Calendar.current.dateInterval(of: .hour, for: self)!.start
    }
}
