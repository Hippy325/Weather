//
//  HourCollectionViewCell.swift
//  Weather
//
//  Created by Tigran Garibyan on 25.02.2026.
//

import UIKit

final class HourCollectionViewCell: UICollectionViewCell {
    
    // MARK: - UI
    
    private let timeLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 16, weight: .bold)
        label.textAlignment = .center
        return label
    }()
    private let weatherImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .white
        return imageView
    }()
    private let tempLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 16, weight: .bold)
        label.textAlignment = .center
        return label
    }()
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 12
        return stack
    }()
    
    // MARK: - Init
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
        setupConstraints()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        stackView.addArrangedSubview(timeLabel)
        stackView.addArrangedSubview(weatherImageView)
        stackView.addArrangedSubview(tempLabel)
        
        contentView.addSubviewEqualTo(
            stackView,
            top: 8,
            bottom: -8,
            leading: 8,
            trailing: -8
        )
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            weatherImageView.widthAnchor.constraint(equalToConstant: 32),
            weatherImageView.heightAnchor.constraint(equalToConstant: 32)
        ])
    }
    
    // MARK: - Configure
    
    func configure(hour: Hour) {
        timeLabel.text = formattedHour(from: hour.time)
        tempLabel.text = hour.temp
        
        if let stringUrl = hour.conditionIcon, let url = URL(string: "https:" + stringUrl) {
            weatherImageView.kf.setImage(with: url)
        }
    }
    
    // MARK: - Private properties
    
    private func formattedHour(from timeString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        formatter.timeZone = .current
        
        guard let date = formatter.date(from: timeString) else {
            return ""
        }
        
        let calendar = Calendar.current
        let now = Date()
        
        let currentHour = calendar.dateInterval(of: .hour, for: now)?.start
        let hourDate = calendar.dateInterval(of: .hour, for: date)?.start
        
        if currentHour == hourDate {
            return "Сейчас"
        }
        
        let hourFormatter = DateFormatter()
        hourFormatter.dateFormat = "HH"
        
        return hourFormatter.string(from: date)
    }
}
