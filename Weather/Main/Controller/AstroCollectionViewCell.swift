//
//  AstroCollectionViewCell.swift
//  Weather
//
//  Created by Tigran Garibyan on 26.02.2026.
//

import UIKit

final class AstroCollectionViewCell: UICollectionViewCell {
    
    // MARK: - UI
    
    private let timeLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 16, weight: .bold)
        label.textAlignment = .center
        return label
    }()
    private let weatherIconView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .yellow
        return imageView
    }()
    private let nameLabel: UILabel = {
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
        stackView.addArrangedSubview(weatherIconView)
        stackView.addArrangedSubview(nameLabel)
        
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
            weatherIconView.widthAnchor.constraint(equalToConstant: 32),
            weatherIconView.heightAnchor.constraint(equalToConstant: 32)
        ])
    }
    
    // MARK: - Configure
    
    func configure(astro: Astro) {
        timeLabel.text = astro.time
        nameLabel.text = astro.type.ruLocalization()
        weatherIconView.image = UIImage(systemName: astro.type.rawValue)
    }
}
