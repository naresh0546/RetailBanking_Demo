//
//  AccountCardView.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI

struct AccountCardView: View {

    let account: BankAccount

    private var formattedBalance: String {

        account.availableBalance.formatted(
            .currency(code: "GBP")
                .locale(Locale(identifier: "en_GB"))
        )
    }

    var body: some View {

        VStack(alignment: .leading, spacing: 14) {

            HStack {

                VStack(alignment: .leading, spacing: 5) {

                    Text(account.accountType.rawValue)
                        .font(.headline)

                    Text(account.maskedNumber)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Image(systemName: accountIcon)
                    .font(.title2)
                    .foregroundStyle(.blue)
            }

            Divider()

            VStack(alignment: .leading, spacing: 5) {

                Text(
                    account.accountType == .creditCard
                    ? "Outstanding Balance"
                    : "Available Balance"
                )
                .font(.caption)
                .foregroundStyle(.secondary)

                Text(formattedBalance)
                    .font(.title2.bold())
                    .monospacedDigit()
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .accessibilityElement(children: .combine)
    }

    private var accountIcon: String {

        switch account.accountType {

        case .current:
            return "building.columns"

        case .savings:
            return "banknote"

        case .creditCard:
            return "creditcard"
        }
    }
}
