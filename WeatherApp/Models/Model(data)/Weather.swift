//
//  Weather.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 29/11/25.
//

import Foundation

struct Weather : Codable{
    let id : Int
    let main : String
    let description : String
    let icon : String
}
