//
//  BankAccount.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

enum AccountType: String, CaseIterable {
    case current = "Current Account"
    case savings = "Savings Account"
    case creditCard = "Credit Card"
}

struct BankAccount: Identifiable, Equatable {
    let id: String
    let accountType: AccountType
    let maskedNumber: String
    let availableBalance: Decimal
}
