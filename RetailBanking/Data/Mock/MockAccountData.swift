//
//  MockAccountData.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import Foundation

enum MockAccountData {
    static let accounts: [BankAccount] = [

        BankAccount(
            id: "current-001",
            accountType: .current,
            maskedNumber: "**** 1234",
            availableBalance: Decimal(string: "5250.00")!
        ),

        BankAccount(
            id: "savings-001",
            accountType: .savings,
            maskedNumber: "**** 5678",
            availableBalance: Decimal(string: "12750.00")!
        ),

        BankAccount(
            id: "credit-001",
            accountType: .creditCard,
            maskedNumber: "**** 9012",
            availableBalance: Decimal(string: "1200.00")!
        )
    ]
}
