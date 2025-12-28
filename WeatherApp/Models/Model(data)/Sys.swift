//
//  Sys.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 30/11/25.
//

import Foundation

struct Sys: Codable {
    let type: Int?
    let id: Int?
    let country: String
    let sunrise: Int
    let sunset: Int
}
