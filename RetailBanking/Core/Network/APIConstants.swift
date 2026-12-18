//
//  APIConstants.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

enum APIConstants {
    static let baseURL = "https://jsonplaceholder.typicode.com"
    static let usersEndpoint = "/users"

    static var usersURL: URL? {
        URL(string: baseURL + usersEndpoint)
    }
}
