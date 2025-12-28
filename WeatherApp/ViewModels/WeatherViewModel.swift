//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 2/12/25.
//

import Foundation
import Combine

class WeatherViewModel{
    @Published private(set) var weatherViewState = WeatherViewState()
    
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage : String?
    
//    @Published private(set) var listForecast : [WeatherForeCast] = []
    @Published private(set) var hourlyForeCast : [HourlyForeCast] = []
    @Published private(set) var dailyForeCast : [DailyForeCast] = []
    
    
    private let service = WeatherService()
    private var cancellables = Set<AnyCancellable>()
    
    // fetch weather by city name
    func fetchWeather(cityName : String){
        guard !cityName.trimmingCharacters(in: .whitespaces).isEmpty else {
            return
        }
        
        service.fetchWeather(forCity: cityName)
            .sink { [weak self] completion in
                guard let self = self else {
                    return
                }
                switch completion{
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                case .finished:
                    return
                }
                
            } receiveValue: { [weak self] response in
                guard let self = self else {
                    return
                }
                self.applyResponseWeather(response: response)
            }
            .store(in: &cancellables)
    }
    
    // fetch weather by lat, lon
    func fetchWeather(lat: Double, lon: Double){
        service.fetchWeather(lat: lat, lon: lon)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self = self else {
                    return
                }
                
                switch completion{
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    print(errorMessage ?? "Lỗi")
                case .finished:
                    print("Fetch thành công")
                    return
                }
            } receiveValue: { [weak self] response in
                guard let self = self else {
                    return
                }
                self.applyResponseWeather(response: response)
            }
            .store(in: &cancellables)

    }
    
    // fetch weather forecast for hourly and daily
    func fetchForecast(lat: Double, lon: Double){
        service.fetchWeatherForeCast(lat: lat, lon: lon).sink { [weak self] completion in
            guard let self = self else {
                return
            }
            switch completion{
            case .failure(let error):
                self.errorMessage = error.localizedDescription
                print(errorMessage ?? "lỗi")
            case .finished:
                print("Fetch thành công")
                return
            }
        } receiveValue: { [weak self] response in
            guard let self = self else {
                return
            }
            self.applyResponseForecast(response: response)
        }
        .store(in: &cancellables)

    }
    
    private func applyResponseWeather(response : WeatherResponse){
        self.weatherViewState.cityName = response.name
        let temp = Int(round(response.main.temp - 273.15))
        self.weatherViewState.temperatureText = "\(temp)°C"
        self.weatherViewState.description = response.weather[0].description
        self.weatherViewState.icon = response.weather[0].icon
        
        let tempMax = Int(round(response.main.temp_max - 273.15))
        self.weatherViewState.maxTemp = "\(tempMax)°C"
        let tempMin = Int(round(response.main.temp_min - 273.15))
        self.weatherViewState.minTemp = "\(tempMin)°C"
        
        // update data for wind
        self.weatherViewState.speed = "\(Int(round((response.wind?.speed ?? 0) * 3.6)))km/h"
        self.weatherViewState.deg = response.wind?.deg ?? 0
        self.weatherViewState.gust = "\(Int(round((response.wind?.gust ?? 0) * 3.6)))km/h"
        
        // update data for visibility
        self.weatherViewState.visibility = response.visibility
        
        // update data for pressure
        self.weatherViewState.pressure = response.main.pressure
        
        // update data for humidity
        self.weatherViewState.humidity = response.main.humidity
    }
    
    
    private func applyResponseForecast(response: ForecastList){
        self.hourlyForeCast = ForecastMapper.makeHourlyForecast(from: response.list)
        self.dailyForeCast = ForecastMapper.makeDailyForecast(from: response.list)
    }
    
}


struct WeatherViewState{
    var cityName : String = "..."
    var temperatureText : String = "-- C"
    var description : String = "..."
    var maxTemp : String = "-- C"
    var minTemp : String = "-- C"
    var icon : String = ""
    
    // wind
    var speed : String = ""
    var deg : Double = 90.0
    var direction : String{
        switch deg{
        case 0, 360:
            return "N"
        case 90:
            return "E"
        case 180:
            return "S"
        case 270:
            return "W"
        case 90...180:
            return "SE"
        case 180...270:
            return "SW"
        case 270...360:
            return "NW"
        default:
            return "NE"
        }
    }
    var gust : String = ""
    
    // visibility
    var visibility : Int = 0
    var visibilityLevel : String {
        let visibilityKM = Double(visibility/1000)
        if visibilityKM >= 10{
            return "Good"
        }
        else if visibilityKM >= 4{
            return "Normal"
        }
        else{
            return "Limit"
        }
    }
    
    // humidity
    var humidity : Int = 0
    var humidityLevel : String {
        if humidity < 30{
            return "Very Dry"
        }
        else if humidity < 40{
            return "Dry"
        }
        else if humidity < 60{
            return "Ideal"
        }
        else if humidity < 70{
            return "Slightly Humid"
        }
        else if humidity < 80{
            return "Humid"
        }
        else{
            return "Very Humid"
        }
    }
    
    // pressure
    var pressure : Int = 0
    var pressureLevel : String{
        if pressure < 1000{
            return "Very Low"
        }
        else if pressure < 1010{
            return "Low"
        }
        else if pressure < 1019{
            return "Normal"
        }
        else if pressure < 1026{
            return "High"
        }
        else {
            return "Very High"
        }
    }
}
