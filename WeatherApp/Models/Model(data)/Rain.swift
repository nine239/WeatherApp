//
//  Rain.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 30/11/25.
//

import Foundation

struct Rain : Codable{
    let oneH : Double
    enum CodingKeys : String, CodingKey{
        case oneH = "1h"
    }
}
