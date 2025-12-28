//
//  ForecastMapper.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 21/12/25.
//

import Foundation

enum ForecastMapper{
    static func makeHourlyForecast(from list : [WeatherForeCast]) -> [HourlyForeCast]{
        return list.prefix(8).map { forecast in
            HourlyForeCast(
                time: DateUtils.hour(from: forecast.dt),
                temp: "\(Int(round(forecast.main.temp - 273.15)))°",
                icon: forecast.weather.first?.icon ?? ""
            )
        }
    }
    
    static func makeDailyForecast(from list : [WeatherForeCast]) -> [DailyForeCast]{
        let grouped = Dictionary(grouping: list) { e in
            return DateUtils.dayKey(from: e.dt)
        }
        
        return grouped.sorted { e1, e2 in
            return e1.key < e2.key
        }
        .map { key, value in
            // min temp
            let tempMin = value.map { forecastEle in
                return forecastEle.main.temp_min - 273.15
            }
            // max temp
            let tempMax = value.map { forecastEle in
                return forecastEle.main.temp_max - 273.15
            }
            
            return DailyForeCast(
                day: DateUtils.dayDisplay(from: value.first?.dt ?? 0),
                minTemp: "\(Int(tempMin.min() ?? 0))°",
                maxTemp: "\(Int(tempMax.max() ?? 0))°",
                icon: value.first?.weather.first?.icon ?? ""
            )
        }
    }
}
