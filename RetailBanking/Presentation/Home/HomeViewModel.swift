//
//  HomeViewModel.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation
import Observation

@Observable
@MainActor
final class HomeViewModel {

    private(set) var customer: Customer?
    private(set) var accounts: [BankAccount] = MockAccountData.accounts

    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let getCustomerUseCase: GetCustomerUseCase

    private var hasLoadedCustomer = false

    init(getCustomerUseCase: GetCustomerUseCase) {
        self.getCustomerUseCase = getCustomerUseCase
    }

    func loadCustomer() async {

        // Avoid unnecessary API calls when switching tabs.
        guard !hasLoadedCustomer, !isLoading else {
            return
        }

        await fetchCustomer()
    }

    func refreshCustomer() async {
        await fetchCustomer()
    }

    func retry() async {
        await fetchCustomer()
    }

    private func fetchCustomer() async {

        guard !isLoading else {
            return
        }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            let result = try await getCustomerUseCase.execute()

            customer = result
            hasLoadedCustomer = true

        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
