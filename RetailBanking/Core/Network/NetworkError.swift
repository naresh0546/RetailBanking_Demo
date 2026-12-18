//
//  NetworkError.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case requestFailed
    case decodingFailed

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL."

        case .invalidResponse:
            return "Invalid server response."

        case .requestFailed:
            return "Unable to fetch customer information."

        case .decodingFailed:
            return "Unable to process server response."
        }
    }
}
