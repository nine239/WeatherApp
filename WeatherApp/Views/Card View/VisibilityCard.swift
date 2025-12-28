//
//  UVCard.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 9/12/25.
//

import Foundation
import UIKit
import Combine

class VisibilityCard : BaseWeatherCardView{
    
    private let titleLabel = UILabel()
    private let valueLabel = UILabel()
    private let levelLabel = UILabel()
    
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
        titleLabel.text = "VISIBILITY"
        titleLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        titleLabel.textColor = .white.withAlphaComponent(0.8)
        
        // value
        valueLabel.text = "..."
        valueLabel.font = UIFont.systemFont(ofSize: 36, weight: .semibold)
        valueLabel.textColor = .white
        
        // level
        levelLabel.text = "Trung bình"
        levelLabel.font = .systemFont(ofSize: 20, weight: .semibold)
        levelLabel.textColor = .white


        // add view
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(valueLabel)
        stackView.addArrangedSubview(levelLabel)
        
        // Auto layout
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            titleLabel.heightAnchor.constraint(equalToConstant: 14),
            titleLabel.topAnchor.constraint(equalTo: stackView.topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: stackView.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: stackView.trailingAnchor)
        ])
        
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            valueLabel.heightAnchor.constraint(equalToConstant: 36),
            valueLabel.leadingAnchor.constraint(equalTo: stackView.leadingAnchor),
            valueLabel.trailingAnchor.constraint(equalTo: stackView.trailingAnchor)
        ])
        
        levelLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            levelLabel.heightAnchor.constraint(equalToConstant: 20),
            levelLabel.leadingAnchor.constraint(equalTo: stackView.leadingAnchor),
            levelLabel.trailingAnchor.constraint(equalTo: stackView.trailingAnchor)
        ])
    }
    
    //bind
    func bind(viewModel : WeatherViewModel){
        viewModel.$weatherViewState.receive(on: DispatchQueue.main)
            .sink { [weak self] weatherState in
                guard let self = self else{
                    return
                }
                self.valueLabel.text = "\(Double(weatherState.visibility/1000))km"
                self.levelLabel.text = "\(weatherState.visibilityLevel)"
            }
            .store(in: &cancellables)
    }
    
}
