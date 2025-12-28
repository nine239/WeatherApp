//
//  WeatherBackgroundView1.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 17/12/25.
//

import Foundation
import UIKit

class WeatherBackgroundView : UIView{
    
    private let gradientLayer = CAGradientLayer()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupGradient()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupGradient(){
        layer.insertSublayer(gradientLayer, at: 0)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }
    
    func apply(style : WeatherBackgroundStyle){
        gradientLayer.colors = style.colors
        gradientLayer.locations = style.locations
    }
}
