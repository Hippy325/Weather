//
//  DayTableViewCell.swift
//  Weather
//
//  Created by Tigran Garibyan on 25.02.2026.
//

import UIKit
import Kingfisher

final class DayTableViewCell: UITableViewCell {
    
    // MARK: - UI
    
    private let dayLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    private let weatherImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .white
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    private let minTempLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white.withAlphaComponent(0.8)
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    private let maxTempLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .right
        return label
    }()
    private let devider: UIView = {
        let view = UIView()
        view.backgroundColor = .blue
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Init
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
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
        selectionStyle = .none
        
        contentView.addSubview(dayLabel)
        contentView.addSubview(weatherImageView)
        contentView.addSubview(minTempLabel)
        contentView.addSubview(maxTempLabel)
        contentView.addSubview(devider)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            dayLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            dayLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            dayLabel.widthAnchor.constraint(equalToConstant: 110),
            
            weatherImageView.leadingAnchor.constraint(equalTo: dayLabel.trailingAnchor),
            weatherImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            weatherImageView.widthAnchor.constraint(equalToConstant: 32),
            weatherImageView.heightAnchor.constraint(equalToConstant: 32),
            
            minTempLabel.trailingAnchor.constraint(equalTo: devider.leadingAnchor, constant: -6),
            minTempLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            
            devider.trailingAnchor.constraint(equalTo: maxTempLabel.leadingAnchor),
            devider.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            devider.heightAnchor.constraint(equalToConstant: 3),
            devider.widthAnchor.constraint(equalToConstant: 40),
            
            maxTempLabel.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -8),
            maxTempLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            maxTempLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            maxTempLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            maxTempLabel.widthAnchor.constraint(equalToConstant: 60)
        ])
    }
    
    // MARK: - Configure
    
    func configure(day: DayWeather, isLast: Bool) {
        dayLabel.text = formattedDay(from: day.date)
        minTempLabel.text = day.minTemp
        maxTempLabel.text = day.maxTemp
        if isLast {
            separatorInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: .greatestFiniteMagnitude)
        }
        
        if let stringUrl = day.conditionIcon, let url = URL(string: "https:" + stringUrl) {
            weatherImageView.kf.setImage(with: url)
        }
    }
    
    // MARK: - Private properties
    
    private func formattedDay(from dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "ru_RU")
        guard let date = formatter.date(from: dateString) else {
            return ""
        }
        let calendar = Calendar.current
        if calendar.isDateInToday(date) {
            return "Сегодня"
        }
        let weekdayFormatter = DateFormatter()
        weekdayFormatter.locale = Locale(identifier: "ru_RU")
        weekdayFormatter.dateFormat = "EE"
        return weekdayFormatter.string(from: date).uppercased()
    }
}
