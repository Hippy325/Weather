//
//  LocationDTO.swift
//  Weather
//
//  Created by Tigran Garibyan on 23.02.2026.
//

struct LocationDTO: Codable {
    let name: String?
    let region: String?
    let country: String?
    
    enum CodingKeys: String, CodingKey {
        case name
        case region
        case country
    }
}
