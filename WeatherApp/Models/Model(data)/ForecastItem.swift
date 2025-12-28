//
//  ForecastItem.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 20/12/25.
//

import Foundation
import UIKit

struct ForecastList : Codable{
    let list : [WeatherForeCast]
}

struct WeatherForeCast : Codable{
    let dt: TimeInterval
    let main : Main
    let weather : [Weather]
}

struct HourlyForeCast{
    let time: String
    let temp: String
    let icon: String
}

struct DailyForeCast{
    let day: String
    let minTemp: String
    let maxTemp: String
    let icon: String
}
