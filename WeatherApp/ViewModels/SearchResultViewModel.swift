//
//  SearchResultViewModel.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 26/12/25.
//

import Foundation
import Combine

class SearchResultViewModel{
    @Published var city : City = City(name: "Ha Noi", country: "VietNam", coord: Coordinates(lon: 105.8412, lat: 21.0245))
    
}
