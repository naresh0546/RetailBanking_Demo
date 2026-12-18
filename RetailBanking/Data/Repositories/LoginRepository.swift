//
//  LoginRepository.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

final class LoginRepositoryImpl: LoginRepositoryProtocol {
    private(set) var isAuthenticated = false

    private let mockUsername = "testuser"
    private let mockPassword = "Password123"

    func login(username: String, password: String) async throws -> Bool {
        let isValid = username == mockUsername &&
                      password == mockPassword

        isAuthenticated = isValid
        return isValid
    }

    func logout() {
        isAuthenticated = false
    }
}

