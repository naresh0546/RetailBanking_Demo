//
//  Customer.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

nonisolated struct Customer: Identifiable, Equatable {
    let id: Int
    let name: String
    let username: String
    let email: String
}
