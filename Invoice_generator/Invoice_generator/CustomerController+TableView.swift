//
//  CustomerController+TableView.swift
//  Invoice_generator
//
//  Created by temp-nts0281 on 02/01/26.
//

import Foundation
import UIKit

extension CustomerController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch activeDropdown {
            case .country:
                return countries.count
            case .state:
                return states.count
            default:
                return 0
            }
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = UITableViewCell(style: .default, reuseIdentifier: nil)

            switch activeDropdown {
            case .country:
                cell.textLabel?.text = countries[indexPath.row].name

            case .state:
                cell.textLabel?.text = states[indexPath.row].text

            case .none:
                cell.textLabel?.text = ""
            }

            return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        
        switch activeDropdown {
            case .country:
                let country = countries[indexPath.row]
                countryButton.setTitle(country.name + " ▼", for: .normal)
                selectedCountry = countries[indexPath.row].name
                print(selectedCountry)
                self.fetchStateDetails(self.selectedCountry)

            case .state:
                let state = states[indexPath.row]
                stateButton.setTitle(state.text + " ▼", for: .normal)
                selectedState = states[indexPath.row].text
                print(selectedState)

            case .none:
                break
            }

            tableView.isHidden = true
            activeDropdown = nil
    }
}
