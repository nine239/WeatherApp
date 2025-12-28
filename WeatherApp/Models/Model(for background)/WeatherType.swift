//
//  WeatherType.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 15/12/25.
//

import Foundation
import UIKit

enum WeatherTime{
    case day
    case night
    
    init(icon : String){
        self = icon.hasSuffix("d") ? .day : .night
    }
}

enum WeatherCondition{
    case clear
    case clouds
    case rain
    case snow
    case thunder
    case mist
    case other
    
    init(icon : String){
        switch icon {
        case "01d", "01n":
            self = .clear
        case "02d", "02n", "03d", "03n", "04d", "04n":
            self = .clouds
        case "09d", "09n", "10d", "10n":
            self = .rain
        case "11d", "11n":
            self = .thunder
        case "13d", "13n":
            self = .snow
        case "50d", "50n":
            self = .mist
        default:
            self = .other
        }
    }
}


enum WeatherBackground{
    case clearDay, clearNight
    case rainDay, rainNight
    case cloudDay, cloudNight
    case thunderDay, thunderNight
    case snowDay, snowNight
    case mistDay, mistNight
    case other
    
    static func make(time : WeatherTime, condition : WeatherCondition) -> WeatherBackground{
        switch (time, condition){
        case (.day, .clear):
            return .clearDay
        case (.night, .clear):
            return .clearNight
        case (.day, .clouds):
            return .cloudDay
        case (.night, .clouds):
            return .cloudNight
        case (.day, .rain):
            return .rainDay
        case (.night, .rain):
            return .rainNight
        case (.day, .snow):
            return .snowDay
        case (.night, .snow):
            return .snowNight
        case (.day, .mist):
            return .mistDay
        case (.night, .mist):
            return .mistNight
        case (.day, .thunder):
            return .thunderDay
        case (.night, .thunder):
            return .thunderNight
        default:
            return .other
        }
    }
}



extension WeatherBackground{
    var style : WeatherBackgroundStyle {
        switch self {
        case .clearDay:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.32, green: 0.67, blue: 0.93, alpha: 1).cgColor,
                    UIColor(red: 0.55, green: 0.85, blue: 0.90, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .clearNight:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.07, green: 0.12, blue: 0.27, alpha: 1).cgColor,
                    UIColor(red: 0.20, green: 0.25, blue: 0.45, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .cloudDay:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.46, green: 0.52, blue: 0.60, alpha: 1).cgColor,
                    UIColor(red: 0.62, green: 0.67, blue: 0.72, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .cloudNight:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.12, green: 0.16, blue: 0.24, alpha: 1).cgColor,
                    UIColor(red: 0.25, green: 0.28, blue: 0.34, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .rainDay:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.30, green: 0.45, blue: 0.60, alpha: 1).cgColor,
                    UIColor(red: 0.45, green: 0.55, blue: 0.65, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .rainNight:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.08, green: 0.12, blue: 0.20, alpha: 1).cgColor,
                    UIColor(red: 0.20, green: 0.24, blue: 0.30, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .thunderDay:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.22, green: 0.25, blue: 0.35, alpha: 1).cgColor,
                    UIColor(red: 0.38, green: 0.32, blue: 0.50, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .thunderNight:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.05, green: 0.05, blue: 0.10, alpha: 1).cgColor,
                    UIColor(red: 0.18, green: 0.16, blue: 0.30, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .snowDay:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.70, green: 0.78, blue: 0.85, alpha: 1).cgColor,
                    UIColor(red: 0.82, green: 0.86, blue: 0.90, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .snowNight:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.18, green: 0.24, blue: 0.36, alpha: 1).cgColor,
                    UIColor.black.cgColor
                ],
                locations: [0, 1],
            )
            
        case .mistDay:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.60, green: 0.68, blue: 0.74, alpha: 1).cgColor,
                    UIColor(red: 0.74, green: 0.78, blue: 0.82, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .mistNight:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.20, green: 0.24, blue: 0.30, alpha: 1).cgColor,
                    UIColor(red: 0.08, green: 0.10, blue: 0.12, alpha: 1).cgColor
                ],
                locations: [0, 1],
            )
            
        case .other:
            return WeatherBackgroundStyle(
                colors: [
                    UIColor(red: 0.25, green: 0.30, blue: 0.35, alpha: 1).cgColor,
                    UIColor.black.cgColor
                ],
                locations: [0, 1],
            )
        }
    }
}
