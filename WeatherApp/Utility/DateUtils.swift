//
//  DateUtils.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 21/12/25.
//

import Foundation

enum DateUtils{
    static let hourFormatter : DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter
    }()
    
    static let dayKeyFormatter : DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        return formatter
    }()
    
    static let dayDisplayFormatter : DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US")
        formatter.dateFormat = "EEE"
        return formatter
    }()
    
    static func hour(from dt : TimeInterval) -> String{
        let date = Date(timeIntervalSince1970: dt)
        return hourFormatter.string(from: date)
    }
    
    static func dayKey(from dt : TimeInterval) -> String{
        let date = Date(timeIntervalSince1970: dt)
        return dayKeyFormatter.string(from: date)
    }
    
    static func dayDisplay(from dt : TimeInterval) -> String{
        let date = Date(timeIntervalSince1970: dt)
        return dayDisplayFormatter.string(from: date)
    }
}
