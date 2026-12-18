//
//  LoginViewModel.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation
import Observation

@Observable
@MainActor
final class LoginViewModel {
    var username: String = ""
    var password: String = ""

    var isLoading: Bool = false
    var errorMessage: String?

    private let loginUseCase: LoginUseCase

    init(loginUseCase: LoginUseCase) {
        self.loginUseCase = loginUseCase
    }

    func login() async -> Bool {
        errorMessage = nil
        isLoading = true

        defer { isLoading = false }

        do {
            let success = try await loginUseCase.execute(
                username: username,
                password: password
            )
            return success

        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
