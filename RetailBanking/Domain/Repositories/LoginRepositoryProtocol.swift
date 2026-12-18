//
//  LoginRepositoryProtocol.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

protocol LoginRepositoryProtocol {
    func login(username: String,password: String) async throws -> Bool
    func logout()
}
