//
//  WeatherService.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 1/12/25.
//

import Foundation
import Combine

enum WeatherServiceError : LocalizedError{
    case badURL
    case apiError(String)
    case unknown
    
    var errorDescription: String? {
        switch self{
        case .badURL:
            return "Bad URL"
        case .apiError(let s):
            return s
        case .unknown:
            return "Unknown error"
        }
    }
}

class WeatherService {
    private let apiKey = "32e03e673ca8d7b7a2732d4d1eac2797"
    
    // Fetch by city name
    func fetchWeather(forCity city : String) -> AnyPublisher<WeatherResponse, Error>{
        // Transform city Name to valid characters in URL
        let encodedCity = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? city
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(encodedCity)&appid=\(apiKey)"
        
        guard let url = URL(string: urlString) else{
            return Fail(error: WeatherServiceError.badURL).eraseToAnyPublisher()
        }
        
        return URLSession.shared.dataTaskPublisher(for: url).tryMap { (data, response) -> Data in
            if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode){
                throw WeatherServiceError.apiError("HTTP \(http.statusCode)")
            }
            return data
        }
        .decode(type: WeatherResponse.self, decoder: JSONDecoder())
        .receive(on: DispatchQueue.main)
        .eraseToAnyPublisher()
    }
    
    // Fetch forecast weather
    func fetchWeatherForeCast(lat: Double, lon: Double) -> AnyPublisher<ForecastList, Error>{
        let urlString = "https://api.openweathermap.org/data/2.5/forecast?lat=\(lat)&lon=\(lon)&appid=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            return Fail(error: WeatherServiceError.badURL).eraseToAnyPublisher()
        }
        
        return URLSession.shared.dataTaskPublisher(for: url).tryMap { (data, response) -> Data in
            if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode){
                throw WeatherServiceError.apiError("\(http.statusCode)")
            }
            return data
        }
        .decode(type: ForecastList.self, decoder: JSONDecoder())
        .receive(on: DispatchQueue.main)
        .eraseToAnyPublisher()
    }
    
    // Fetch weather by lat, lon
    func fetchWeather(lat: Double, lon: Double) -> AnyPublisher<WeatherResponse, Error>{
        let urlString = "https://api.openweathermap.org/data/2.5/weather?lat=\(lat)&lon=\(lon)&appid=\(apiKey)"
        
        guard let url = URL(string: urlString) else{
            return Fail(error: WeatherServiceError.badURL).eraseToAnyPublisher()
        }
        
        return URLSession.shared.dataTaskPublisher(for: url).tryMap { (data, response) -> Data in
            if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode){
                throw WeatherServiceError.apiError("\(http.statusCode)")
            }
            return data
        }
        .decode(type: WeatherResponse.self, decoder: JSONDecoder())
        .receive(on: DispatchQueue.main)
        .eraseToAnyPublisher()
    }
}
