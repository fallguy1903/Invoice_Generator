//
//  CountryStateModel.swift
//  Invoice_generator
//
//  Created by temp-nts0281 on 02/01/26.
//

import Foundation

struct CountryResponse: Codable {
    let results: [Country]
}

struct Country: Codable {
    let country_id: Int
    let name: String
}

struct stateResponse: Codable {
    let states: [State]
}
struct State: Codable {
    let text: String
}
