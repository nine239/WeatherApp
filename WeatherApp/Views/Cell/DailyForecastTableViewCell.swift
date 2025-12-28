//
//  TenDayFCTableViewCell.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 4/11/25.
//

import UIKit

class DailyForecastTableViewCell: UITableViewCell {

    static let identifier = "TenDayFCTableViewCell"
    
    private let dayLabel : UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
        label.textColor = .blue
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    
    private let iconImage : UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .blue
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let minTemperatureInDay : UILabel = {
        let minLabel = UILabel()
        minLabel.textAlignment = .center
        minLabel.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        minLabel.textColor = .white.withAlphaComponent(0.8)
        minLabel.translatesAutoresizingMaskIntoConstraints = false
        return minLabel
    }()
    
    
    private let maxTemperatureInDay : UILabel = {
        let maxLabel = UILabel()
        maxLabel.textAlignment = .center
        maxLabel.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        maxLabel.textColor = .white.withAlphaComponent(0.8)
        maxLabel.translatesAutoresizingMaskIntoConstraints = false
        return maxLabel
    }()
    
    private func setupUI(){
        contentView.addSubview(dayLabel)
        contentView.addSubview(iconImage)
        contentView.addSubview(minTemperatureInDay)
        contentView.addSubview(maxTemperatureInDay)
        
        NSLayoutConstraint.activate([
            // Auto layout for dayLabel
            dayLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            dayLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            dayLabel.widthAnchor.constraint(equalToConstant: 70),
            dayLabel.heightAnchor.constraint(equalToConstant: 15),
            
            // Auto layout for icon image
            iconImage.leadingAnchor.constraint(equalTo: dayLabel.trailingAnchor, constant: 15),
            iconImage.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconImage.widthAnchor.constraint(equalToConstant: 25),
            iconImage.heightAnchor.constraint(equalToConstant: 25),
            
            // Auto layout for minTemperatureInDay
            minTemperatureInDay.leadingAnchor.constraint(equalTo: iconImage.trailingAnchor, constant: 25),
            minTemperatureInDay.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            minTemperatureInDay.widthAnchor.constraint(equalToConstant: 70),
            minTemperatureInDay.heightAnchor.constraint(equalToConstant: 15),
            
            // Auto layout for maxTemperatureInDay
            maxTemperatureInDay.widthAnchor.constraint(equalToConstant: 70),
            maxTemperatureInDay.heightAnchor.constraint(equalToConstant: 15),
            maxTemperatureInDay.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -25),
            maxTemperatureInDay.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }
    
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor = .clear
        backgroundColor = .clear
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(day : String, iconString : String, minTemp : String, maxTemp : String){
        let resultIcon = IconMapper.transformIcon(icon: iconString)
        dayLabel.text = day
        iconImage.image = UIImage(named: resultIcon)
        minTemperatureInDay.text = "Min:\(minTemp)"
        maxTemperatureInDay.text = "Max:\(maxTemp)"
    }

}
