//
//  IntrisicTableView.swift
//  Weather
//
//  Created by Tigran Garibyan on 25.02.2026.
//

import UIKit

class IntrisicTableView: UITableView {
    override var intrinsicContentSize: CGSize {
        self.layoutIfNeeded()
        return self.contentSize
    }

    override var contentSize: CGSize {
        didSet {
            self.invalidateIntrinsicContentSize()
        }
    }
}
