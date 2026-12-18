//
//  CustomerDTO.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

struct CustomerDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let username: String
    let email: String

    func mapToModel() -> Customer {
        Customer(
            id: id,
            name: name,
            username: username,
            email: email
        )
    }
}
