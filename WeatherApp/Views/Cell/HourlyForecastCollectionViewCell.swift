//
//  HourlyCollectionViewCell.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 31/10/25.
//

import UIKit

class HourlyForecastCollectionViewCell: UICollectionViewCell {
    static let identifier = "HourlyCollectionViewCell"
    
    private let hourLabel : UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.textColor = .white.withAlphaComponent(0.8)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let imageIcon : UIImageView = {
        let imageView = UIImageView()
        imageView.tintColor = .white
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let temperatureForHour : UILabel = {
        let temp = UILabel()
        temp.textAlignment = .center
        temp.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        temp.textColor = .white.withAlphaComponent(0.8)
        temp.translatesAutoresizingMaskIntoConstraints = false
        return temp
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(hourLabel)
        contentView.addSubview(imageIcon)
        contentView.addSubview(temperatureForHour)
        
        NSLayoutConstraint.activate([
            hourLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            hourLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            hourLabel.widthAnchor.constraint(equalToConstant: 50),
            hourLabel.heightAnchor.constraint(equalToConstant: 20),
            imageIcon.topAnchor.constraint(equalTo: hourLabel.bottomAnchor, constant: 8),
            imageIcon.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            imageIcon.widthAnchor.constraint(equalToConstant: 25),
            imageIcon.heightAnchor.constraint(equalToConstant: 25),
            temperatureForHour.topAnchor.constraint(equalTo: imageIcon.bottomAnchor, constant: 8),
            temperatureForHour.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            temperatureForHour.widthAnchor.constraint(equalToConstant: 35),
            temperatureForHour.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(time : String, iconName : String, temp : String){
        let resultIcon = IconMapper.transformIcon(icon: iconName)
        hourLabel.text = time
        imageIcon.image = UIImage(named: resultIcon)
        temperatureForHour.text = temp
    }
}
