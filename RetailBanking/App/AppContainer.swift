//
//  AppContainer.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

@MainActor
final class AppContainer {
    let networkManager: NetworkManagerProtocol

    let customerRepository: CustomerRepositoryProtocol
    let loginRepository: LoginRepositoryProtocol

    let getCustomerUseCase: GetCustomerUseCase
    let loginUseCase: LoginUseCase

    init(networkManager: NetworkManagerProtocol = NetworkManager()) {
        self.networkManager = networkManager

        let customerRepository = CustomerRepositoryImpl(networkManager: networkManager)
        let loginRepository = LoginRepositoryImpl()

        self.customerRepository = customerRepository
        self.loginRepository = loginRepository

        self.getCustomerUseCase = GetCustomerUseCase(customerRepository: customerRepository)
        self.loginUseCase = LoginUseCase(loginRepository: loginRepository)
    }
}
