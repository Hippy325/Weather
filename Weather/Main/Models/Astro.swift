//
//  Astro.swift
//  Weather
//
//  Created by Tigran Garibyan on 26.02.2026.
//

import Foundation

struct Astro: Equatable {
    enum AstroType: String {
        case sunrise
        case sunset
        
        func ruLocalization() -> String {
            switch self {
            case .sunrise:
                return "рассвет"
            case .sunset:
                return "закат"
            }
        }
    }
    let time: String
    let type: AstroType
    
    init(time: String, type: AstroType) {
        self.time = time
        self.type = type
    }
}
