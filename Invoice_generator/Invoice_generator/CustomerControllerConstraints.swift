//
//  CustomerControllerConstraints.swift
//  Invoice_generator
//
//  Created by temp-nts0281 on 06/01/26.
//

import Foundation
import UIKit

extension CustomerController {
    func setupConstraints() {
        customerNameLabel.translatesAutoresizingMaskIntoConstraints = false
        customerName.translatesAutoresizingMaskIntoConstraints = false
        emailLabel.translatesAutoresizingMaskIntoConstraints = false
        email.translatesAutoresizingMaskIntoConstraints = false
        streetLabel.translatesAutoresizingMaskIntoConstraints = false
        street.translatesAutoresizingMaskIntoConstraints = false
        countryStateStackView.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        countryLabel.translatesAutoresizingMaskIntoConstraints = false
        stateLabel.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        cityZipStackView.translatesAutoresizingMaskIntoConstraints = false
        cityLabel.translatesAutoresizingMaskIntoConstraints = false
        doneButton.translatesAutoresizingMaskIntoConstraints = false
        zipLabel.translatesAutoresizingMaskIntoConstraints = false
        stateLabel.translatesAutoresizingMaskIntoConstraints = false

        

        
        NSLayoutConstraint.activate([
            customerNameLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            customerNameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            customerNameLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            customerNameLabel.heightAnchor.constraint(equalToConstant: 20),
            
            customerName.topAnchor.constraint(equalTo: customerNameLabel.bottomAnchor, constant: 10),
            customerName.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            customerName.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            customerName.heightAnchor.constraint(equalToConstant: 40),
            
            emailLabel.topAnchor.constraint(equalTo: customerName.bottomAnchor, constant: 20),
            emailLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            emailLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            emailLabel.heightAnchor.constraint(equalToConstant: 30),
            
            email.topAnchor.constraint(equalTo: emailLabel.bottomAnchor, constant: 10),
            email.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            email.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            email.heightAnchor.constraint(equalToConstant: 40),
            
            streetLabel.topAnchor.constraint(equalTo: email.bottomAnchor, constant: 20),
            streetLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            streetLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            streetLabel.heightAnchor.constraint(equalToConstant: 30),
            
            street.topAnchor.constraint(equalTo: streetLabel.bottomAnchor, constant: 10),
            street.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            street.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            street.heightAnchor.constraint(equalToConstant: 40),
            
            countryLabel.topAnchor.constraint(equalTo: street.bottomAnchor, constant:20),
            countryLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            countryLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            countryLabel.heightAnchor.constraint(equalToConstant: 30),
            
            stateLabel.topAnchor.constraint(equalTo: street.bottomAnchor, constant:20),
            stateLabel.leadingAnchor.constraint(equalTo: stateButton.leadingAnchor, constant: 5),
            stateLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            stateLabel.heightAnchor.constraint(equalToConstant: 30),
            
            countryStateStackView.topAnchor.constraint(equalTo: countryLabel.bottomAnchor, constant: 10),
            countryStateStackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            countryStateStackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            countryStateStackView.heightAnchor.constraint(equalToConstant: 40),
            
            cityLabel.topAnchor.constraint(equalTo: countryStateStackView.bottomAnchor, constant:20),
            cityLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            cityLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            cityLabel.heightAnchor.constraint(equalToConstant: 30),
            
            zipLabel.topAnchor.constraint(equalTo: countryStateStackView.bottomAnchor, constant:20),
            zipLabel.leadingAnchor.constraint(equalTo: zip.leadingAnchor, constant: 5),
            zipLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            zipLabel.heightAnchor.constraint(equalToConstant: 30),
            
            cityZipStackView.topAnchor.constraint(equalTo: cityLabel.bottomAnchor, constant: 10),
            cityZipStackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            cityZipStackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            cityZipStackView.heightAnchor.constraint(equalToConstant: 40),
            
            doneButton.bottomAnchor.constraint(equalTo:view.safeAreaLayoutGuide.bottomAnchor,constant: -10),
            doneButton.leadingAnchor.constraint(equalTo:view.safeAreaLayoutGuide.leadingAnchor,constant: 20),
            doneButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            doneButton.heightAnchor.constraint(equalToConstant: 40),
        ])

    }
}
