//
//  IconMapper.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 22/12/25.
//

import Foundation

enum IconMapper{
    static func transformIcon(icon : String) -> String{
        switch icon{
        case "01d":
            return "sun.max.fill"
        case "01n":
            return "moon.stars.fill"
        case "02d":
            return "cloud.sun.fill"
        case "02n":
            return "cloud.moon.fill"
        case "03d", "03n", "04d", "04n":
            return "cloud.fill"
        case "09d", "09n":
            return "cloud.rain.fill"
        case "10d":
            return "sun.rain.fill"
        case "10n":
            return "cloud.moon.rain.fill"
        case "11d", "11n":
            return "cloud.bolt.rain.fill"
        case "13d", "13n":
            return "snow"
        case "50d", "50n":
            return "cloud.fog.fill"
        default:
            return "questionmark"
        }
    }
}
