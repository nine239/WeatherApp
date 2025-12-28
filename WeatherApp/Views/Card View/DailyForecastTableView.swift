//
//  FiveDayForeCastTB.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 18/12/25.
//

import Foundation
import UIKit
import Combine

class DailyForecastTableView : UIView, UITableViewDataSource, UITableViewDelegate{
    
    private let tbView = UITableView()
    private var dailyForecast : [DailyForeCast] = []
    private var cancellables = Set<AnyCancellable>()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        setupTV()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView(){
        let blur = UIBlurEffect(style: .systemUltraThinMaterial)
        let blurView = UIVisualEffectView(effect: blur)
        
        addSubview(blurView)
        
        blurView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            blurView.topAnchor.constraint(equalTo: topAnchor),
            blurView.leadingAnchor.constraint(equalTo: leadingAnchor),
            blurView.trailingAnchor.constraint(equalTo: trailingAnchor),
            blurView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        layer.cornerRadius = 20
        layer.masksToBounds = true
    }
    
    private func setupTV(){
        
        tbView.backgroundColor = .clear
        
        tbView.dataSource = self
        tbView.delegate = self
        
        tbView.register(DailyForecastTableViewCell.self, forCellReuseIdentifier: DailyForecastTableViewCell.identifier)
        
        addSubview(tbView)
        
        tbView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tbView.topAnchor.constraint(equalTo: topAnchor),
            tbView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tbView.trailingAnchor.constraint(equalTo: trailingAnchor),
            tbView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    func bind(viewModel : WeatherViewModel){
        viewModel.$dailyForeCast.receive(on: DispatchQueue.main)
            .sink { [weak self] daily in
                guard let self = self else {
                    return
                }
                self.dailyForecast = daily
                self.tbView.reloadData()
            }
            .store(in: &cancellables)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dailyForecast.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: DailyForecastTableViewCell.identifier, for: indexPath) as? DailyForecastTableViewCell{
            cell.configure(day: dailyForecast[indexPath.row].day, iconString: dailyForecast[indexPath.row].icon, minTemp: dailyForecast[indexPath.row].minTemp, maxTemp: dailyForecast[indexPath.row].maxTemp)
            return cell
        }
        return UITableViewCell()
        
    }
    
}
