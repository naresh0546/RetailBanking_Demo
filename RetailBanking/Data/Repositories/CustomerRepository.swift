//
//  CustomerRepository.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

final class CustomerRepositoryImpl: CustomerRepositoryProtocol {
    private let networkManager: NetworkManagerProtocol

    init(networkManager: NetworkManagerProtocol) {
        self.networkManager = networkManager
    }

    func fetchCustomer() async throws -> Customer {
        guard let url = APIConstants.usersURL else {
            throw NetworkError.invalidURL
        }

        let customers = try await networkManager.request(
            [CustomerDTO].self,
            from: url
        )

        guard let firstCustomer = customers.first else {
            throw NetworkError.requestFailed
        }

        return firstCustomer.mapToModel()
    }
}
