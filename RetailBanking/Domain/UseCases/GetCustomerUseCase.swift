//
//  GetCustomerUseCase.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

struct GetCustomerUseCase {
    private let customerRepository: CustomerRepositoryProtocol

    init(customerRepository: CustomerRepositoryProtocol) {
        self.customerRepository = customerRepository
    }

    func execute() async throws -> Customer {
        return try await customerRepository.fetchCustomer()
    }
}

