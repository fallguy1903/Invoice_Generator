//
//  CustomerController+API.swift
//  Invoice_generator
//
//  Created by temp-nts0281 on 02/01/26.
//

import Foundation
import UIKit

extension CustomerController {
    func fetchCountryDetails() {

        guard let url = URL(string : "https://invoice.zoho.com/api/v3/meta/countries")
        else {
           print("Invalid API request")
           return
        }


        URLSession.shared.dataTask(with: url) { data, response, error in

            if let error = error {
                print(error.localizedDescription)
                return
            }

            guard let data = data else { return }

            do {
                let response = try JSONDecoder().decode(CountryResponse.self, from: data)
                let fetched_countries = response.results
                
                DispatchQueue.main.async {
                    self.countries = fetched_countries
                    //self.printCountries()
                    self.tableView.reloadData()
                }
            } catch {
                print(error)
            }
        }.resume()
    }
    
    
    func fetchStateDetails(_ sCountry: String) {
        guard let url = URL(string : "https://invoice.zoho.com/api/v3/meta/states?country_code=\(sCountry)")
        else {
           print("Invalid API request")
           return
        }
        URLSession.shared.dataTask(with: url){ data, response, error in
            if let error = error {
                print(error.localizedDescription)
                return
            }

            guard let data = data else { return }
            
            do {
                let response = try JSONDecoder().decode(stateResponse.self, from: data)
                let fetched_states = response.states
                
                DispatchQueue.main.async {
                    self.states = fetched_states
                    self.tableView.reloadData()
                }
            } catch {
                print(error)
            }
        }.resume()
    }

}
