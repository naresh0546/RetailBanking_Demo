//
//  LoginUseCase.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

enum LoginError: LocalizedError, Equatable {
    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername:
            return "Please enter your username."

        case .emptyPassword:
            return "Please enter your password."

        case .invalidCredentials:
            return "Invalid username or password."
        }
    }
}

struct LoginUseCase {
    private let loginRepository: LoginRepositoryProtocol

    init(loginRepository: LoginRepositoryProtocol) {
        self.loginRepository = loginRepository
    }

    func execute(username: String, password: String) async throws -> Bool {
        guard !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw LoginError.emptyUsername
        }

        guard !password.isEmpty else {
            throw LoginError.emptyPassword
        }

        let isAuthenticated = try await loginRepository.login(
            username: username,
            password: password
        )

        guard isAuthenticated else {
            throw LoginError.invalidCredentials
        }

        return true
    }

    func logout() {
        loginRepository.logout()
    }
}
