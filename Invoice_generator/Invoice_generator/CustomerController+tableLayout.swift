//
//  CustomerController+tableLayout.swift
//  Invoice_generator
//
//  Created by temp-nts0281 on 02/01/26.
//

import Foundation
import UIKit

extension CustomerController {
    
    func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.isHidden = true
        tableView.layer.borderWidth = 1
        tableView.layer.borderColor = UIColor.lightGray.cgColor
        
        tableViewTopConstraint = tableView.topAnchor.constraint(
            equalTo: countryStateStackView.bottomAnchor,
            constant: 4
        )
        tableViewLeadingConstraint = tableView.leadingAnchor.constraint(equalTo: countryButton.leadingAnchor)
        tableViewTrailingConstraint = tableView.trailingAnchor.constraint(equalTo: countryButton.trailingAnchor)
        
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableViewTopConstraint,
            tableViewLeadingConstraint,
            tableViewTrailingConstraint,
            tableView.heightAnchor.constraint(equalToConstant: 200)
        ])
        
    }
}
