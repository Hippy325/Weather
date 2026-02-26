//
//  UIStackView+Extension.swift
//  Weather
//
//  Created by Tigran Garibyan on 24.02.2026.
//

import UIKit

extension UIStackView {
    func addPadding(horizontal: Double = 0, vertical: Double = 0) {
        addArrangedSubview(
            UIView(
                frame: CGRect(x: 0, y: 0, width: horizontal, height: vertical)
            )
        )
    }
}
