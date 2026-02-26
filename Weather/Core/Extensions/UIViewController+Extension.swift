//
//  UIViewController+Extension.swift
//  Weather
//
//  Created by Tigran Garibyan on 26.02.2026.
//

import UIKit

extension UIViewController {
    func showErrorAlert(
        message: String,
        _ cancle: @escaping () -> ()
    ) {
        let alert = UIAlertController(
            title: "Ошибка",
            message: message,
            preferredStyle: .alert
        )
        
        let okAction = UIAlertAction(title: "ОК", style: .default) { _ in
            cancle()
        }
        alert.addAction(okAction)
        
        present(alert, animated: true)
    }
}
