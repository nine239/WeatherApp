//
//  ViewController.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 23/10/25.
//

import UIKit
import Combine

class ViewController: UIViewController {
    
    private let viewModel = WeatherViewModel()
    private var cancellables = Set<AnyCancellable>()
    private let hourlyFCCollectionView = HourlyForecastCollectionView()
    private let dailyFCTableView = DailyForecastTableView()
    private let searchResultVM = SearchResultViewModel()
    
    private let weatherUI = WeatherUIComponents()
    
    override func loadView() {
        self.view = weatherUI
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        bindViewModel()
        bindSearchResult()
        weatherUI.searchButton.addTarget(self, action: #selector(actionSearchButton), for: .touchUpInside)
        weatherUI.hourlyForecastCollectionView.bind(viewModel: viewModel)
        weatherUI.dailyForecastTableView.bind(viewModel: viewModel)
        weatherUI.windView.bind(viewModel: viewModel)
        weatherUI.visibilityView.bind(viewModel: viewModel)
        weatherUI.pressureView.bind(viewModel: viewModel)
        weatherUI.humidityView.bind(viewModel: viewModel)
//        viewModel.fetchWeather(lat: 21.0245, lon: 105.8412)
//        viewModel.fetchForecast(lat: 21.0245, lon: 105.8412)
    }
    
    // Binding view model
    func bindViewModel(){
        viewModel.$weatherViewState.receive(on: DispatchQueue.main)
            .sink { [weak self] weatherState in
                guard let self = self else {
                    return
                }
                self.weatherUI.textLocation.text = weatherState.cityName
                self.weatherUI.currentTemperature.text = weatherState.temperatureText
                self.weatherUI.descriptionLabel.text = weatherState.description
                self.weatherUI.maxTemp.text = weatherState.maxTemp
                self.weatherUI.minTemp.text = weatherState.minTemp
                self.weatherUI.applyBackground(icon: weatherState.icon)
            }
            .store(in: &cancellables)
    }
    
    func bindSearchResult(){
        searchResultVM.$city.receive(on: DispatchQueue.main)
            .sink { city in
                self.viewModel.fetchWeather(lat: city.coord.lat, lon: city.coord.lon)
                self.viewModel.fetchForecast(lat: city.coord.lat, lon: city.coord.lon)
            }
            .store(in: &cancellables)
    }
    
    @objc func actionSearchButton(){
        let vc = CitySearchViewController()
        vc.resultsController.searchResultVM = searchResultVM
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
