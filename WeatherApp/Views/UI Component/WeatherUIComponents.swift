//
//  WeatherUIComponents.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 5/12/25.
//

import Foundation
import UIKit

class WeatherUIComponents : UIView{
    
    let background = WeatherBackgroundView()
    
    let scrollView = UIScrollView()
    let contentView = UIView()
    
    let searchButton : UIButton = {
        let button = UIButton()
        button.setTitle("Search", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        button.setTitleColor(.black, for: .normal)
        button.backgroundColor = .cyan
        button.layer.cornerRadius = 20
        button.layer.masksToBounds = true
        return button
    }()
    
    let textLocation : UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 40, weight: .light)
        label.textColor = .white.withAlphaComponent(0.8)
        label.textAlignment = .center
        label.text = "Vị trí của tôi"
        //        label.frame.size.height = 40
        return label
    }()
    
    let currentTemperature : UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 100, weight: .light)
        label.textColor = .white.withAlphaComponent(0.8)
        label.textAlignment = .center
        label.text = "--" + "°C"
        //        label.frame.size.height = 100
        return label
    }()
    
    let descriptionLabel : UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white.withAlphaComponent(0.8)
        label.textAlignment = .center
        label.text = "Description ..."
        return label
    }()
    
    let maxTemp : UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white.withAlphaComponent(0.8)
        label.textAlignment = .center
        label.text = "Max ..."
        return label
    }()
    
    let minTemp : UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white.withAlphaComponent(0.8)
        label.textAlignment = .center
        label.text = "Min ..."
        return label
    }()
    
    let hourlyForecastCollectionView = HourlyForecastCollectionView()
    
    let dailyForecastTableView = DailyForecastTableView()
    
    let windView = WindCard()
    let visibilityView = VisibilityCard()
    let humidityView = HumidityCard()
    let pressureView = PressureCard()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupBackground()
        setupUI()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func applyBackground(icon : String){
        let time = WeatherTime(icon: icon)
        let condition = WeatherCondition(icon: icon)
        let type = WeatherBackground.make(time: time, condition: condition)
        let style = type.style
        background.apply(style: style)
    }
    
    func setupBackground(){
        addSubview(background)
        
        background.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            background.topAnchor.constraint(equalTo: topAnchor),
            background.leadingAnchor.constraint(equalTo: leadingAnchor),
            background.trailingAnchor.constraint(equalTo: trailingAnchor),
            background.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    private func setupUI(){
        
        addSubview(scrollView)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        
        self.scrollView.showsVerticalScrollIndicator = true
        contentView.backgroundColor = .clear
        
        // Add content view in scroll view
        scrollView.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        // Add views to contentView
        contentView.addSubview(textLocation)
        contentView.addSubview(currentTemperature)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(maxTemp)
        contentView.addSubview(minTemp)
        contentView.addSubview(hourlyForecastCollectionView)
        contentView.addSubview(dailyForecastTableView)
        contentView.addSubview(windView)
        contentView.addSubview(visibilityView)
        contentView.addSubview(humidityView)
        contentView.addSubview(pressureView)
        contentView.addSubview(searchButton)
        
        background.translatesAutoresizingMaskIntoConstraints = false
        
        dailyForecastTableView.backgroundColor = .clear
        
        textLocation.translatesAutoresizingMaskIntoConstraints = false
        currentTemperature.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        maxTemp.translatesAutoresizingMaskIntoConstraints = false
        minTemp.translatesAutoresizingMaskIntoConstraints = false
        hourlyForecastCollectionView.translatesAutoresizingMaskIntoConstraints = false
        dailyForecastTableView.translatesAutoresizingMaskIntoConstraints = false
        windView.translatesAutoresizingMaskIntoConstraints = false
        visibilityView.translatesAutoresizingMaskIntoConstraints = false
        humidityView.translatesAutoresizingMaskIntoConstraints = false
        pressureView.translatesAutoresizingMaskIntoConstraints = false
        searchButton.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupLayout(){
        // Auto layout scrollView with superview
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        // Auto layout contentView with scrollView
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            
            // Width of contentView must equal to width of scrollView
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
        
        NSLayoutConstraint.activate([
            // Auto layout searchButton
            searchButton.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 15),
            searchButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            searchButton.widthAnchor.constraint(equalToConstant: 80),
            searchButton.heightAnchor.constraint(equalToConstant: 35),
            
            // Auto layout textLocation with contentView
            textLocation.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 50),
            textLocation.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            textLocation.heightAnchor.constraint(equalToConstant: 40),
            
            // Auto layout currentTemperature with contentView and textLocation
            currentTemperature.topAnchor.constraint(equalTo: textLocation.bottomAnchor, constant: 25),
            currentTemperature.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            currentTemperature.heightAnchor.constraint(equalToConstant: 100),
            
            // Auto layout descriptionLabel with currentTemperature and contentView
            descriptionLabel.topAnchor.constraint(equalTo: currentTemperature.bottomAnchor, constant: 15),
            descriptionLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            descriptionLabel.heightAnchor.constraint(equalToConstant: 20),
            
            // Auto layout maxTemp with descriptionLabel and contentView
            maxTemp.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 10),
            maxTemp.widthAnchor.constraint(equalToConstant: 55),
            maxTemp.heightAnchor.constraint(equalToConstant: 20),
            maxTemp.trailingAnchor.constraint(equalTo: contentView.centerXAnchor, constant: -5),
            
            // Auto layout minTemp with maxTemp, descriptionLabel and contentView
            minTemp.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 10),
            minTemp.widthAnchor.constraint(equalToConstant: 55),
            minTemp.heightAnchor.constraint(equalToConstant: 20),
            minTemp.leadingAnchor.constraint(equalTo: contentView.centerXAnchor, constant: 5),
            
            // Auto layout hourlyCollectionView with maxTemp and contentView
            hourlyForecastCollectionView.topAnchor.constraint(equalTo: maxTemp.bottomAnchor, constant: 30),
            hourlyForecastCollectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            hourlyForecastCollectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            hourlyForecastCollectionView.heightAnchor.constraint(equalToConstant: 100),
            
            // Auto layout TenDayFCTV
            dailyForecastTableView.topAnchor.constraint(equalTo: hourlyForecastCollectionView.bottomAnchor, constant: 10),
            dailyForecastTableView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            dailyForecastTableView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            dailyForecastTableView.heightAnchor.constraint(equalToConstant: DailyForecastTableViewCell().contentView.frame.size.height*6 + 20),
            
            // Auto layout avgTempView
            windView.topAnchor.constraint(equalTo: dailyForecastTableView.bottomAnchor, constant: 10),
            windView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15),
            windView.trailingAnchor.constraint(equalTo: contentView.centerXAnchor, constant: -5),
            windView.heightAnchor.constraint(equalTo: windView.widthAnchor),
            
            // Auto layout uvView
            visibilityView.topAnchor.constraint(equalTo: dailyForecastTableView.bottomAnchor, constant: 10),
            visibilityView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15),
            visibilityView.leadingAnchor.constraint(equalTo: contentView.centerXAnchor, constant: 5),
            visibilityView.heightAnchor.constraint(equalTo: visibilityView.widthAnchor),
            
            // Auto layout humidityView
            humidityView.topAnchor.constraint(equalTo: windView.bottomAnchor, constant: 10),
            humidityView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15),
            humidityView.trailingAnchor.constraint(equalTo: contentView.centerXAnchor, constant: -5),
            humidityView.heightAnchor.constraint(equalTo: humidityView.widthAnchor),
            
            // Auto layout pressureView
            pressureView.topAnchor.constraint(equalTo: visibilityView.bottomAnchor, constant: 10),
            pressureView.leadingAnchor.constraint(equalTo: contentView.centerXAnchor, constant: 5),
            pressureView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15),
            pressureView.heightAnchor.constraint(equalTo: pressureView.widthAnchor),
            
            // Specify bottom of contentView
            pressureView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
}

