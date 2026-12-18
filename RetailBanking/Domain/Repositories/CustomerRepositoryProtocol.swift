//
//  CustomerRepositoryProtocol.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

protocol CustomerRepositoryProtocol {
    func fetchCustomer() async throws -> Customer
}
