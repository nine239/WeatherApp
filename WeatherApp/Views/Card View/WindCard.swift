//
//  AverageTempCard.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 9/12/25.
//

import Foundation
import UIKit
import Combine

class WindCard : BaseWeatherCardView{
    
    private let titleLabel = UILabel()
    private let speedValue = UILabel()
    private let direction = UILabel()
    private let gust = UILabel()
    private var cancellables = Set<AnyCancellable>()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setup(){
        // title
        titleLabel.text = "WIND"
        titleLabel.textAlignment = .left
        titleLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        titleLabel.textColor = .white.withAlphaComponent(0.8)
        
        // Value
        speedValue.text = "Speed : "
        speedValue.textAlignment = .left
        speedValue.font = UIFont.systemFont(ofSize: 36, weight: .semibold)
        speedValue.textColor = .white
        
        // Description
        direction.text = "Direction : "
        direction.font = UIFont.systemFont(ofSize: 20)
        direction.textColor = .white
        
        // Gust
        gust.text = "Gust : "
        gust.font = .systemFont(ofSize: 20)
        gust.textColor = .white
        
        // Add into stack
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(speedValue)
        stackView.addArrangedSubview(direction)
        stackView.addArrangedSubview(gust)
        
        // Auto layout
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            titleLabel.heightAnchor.constraint(equalToConstant: 14),
            titleLabel.topAnchor.constraint(equalTo: stackView.topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: stackView.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: stackView.trailingAnchor)
        ])
        
        speedValue.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            speedValue.heightAnchor.constraint(equalToConstant: 36),
            speedValue.leadingAnchor.constraint(equalTo: stackView.leadingAnchor),
            speedValue.trailingAnchor.constraint(equalTo: stackView.trailingAnchor)
        ])
        
        direction.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            direction.heightAnchor.constraint(equalToConstant: 20),
            direction.leadingAnchor.constraint(equalTo: stackView.leadingAnchor),
            direction.trailingAnchor.constraint(equalTo: stackView.trailingAnchor)
        ])
        
        gust.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            gust.heightAnchor.constraint(equalToConstant: 20),
            gust.leadingAnchor.constraint(equalTo: stackView.leadingAnchor),
            gust.trailingAnchor.constraint(equalTo: stackView.trailingAnchor)
        ])
    }
    
    // bind
    func bind(viewModel : WeatherViewModel){
        viewModel.$weatherViewState.receive(on: DispatchQueue.main)
            .sink { [weak self] weatherState in
                guard let self = self else{
                    return
                }
                self.speedValue.text = weatherState.speed
                self.direction.text = "Direction : \(weatherState.direction)"
                self.gust.text = "Gust : \(weatherState.gust)"
            }
            .store(in: &cancellables)
    }
    
}
