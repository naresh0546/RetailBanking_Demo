//
//  AccountDetailsView.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI

struct AccountDetailsView: View {

    let account: BankAccount

    private var formattedBalance: String {
        account.availableBalance.formatted(
            .currency(code: "GBP")
                .locale(Locale(identifier: "en_GB"))
        )
    }

    var body: some View {

        VStack(spacing: 24) {

            Image(systemName: "creditcard.fill")
                .font(.system(size: 50))
                .foregroundStyle(.blue)

            Text(account.accountType.rawValue)
                .font(.title.bold())

            VStack(spacing: 12) {

                detailRow(
                    title: "Account Number",
                    value: account.maskedNumber
                )

                Divider()

                detailRow(
                    title: account.accountType == .creditCard
                    ? "Outstanding Balance"
                    : "Available Balance",
                    value: formattedBalance
                )
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16))

            Spacer()
        }
        .padding()
        .navigationTitle("Account Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func detailRow(
        title: String,
        value: String
    ) -> some View {

        HStack {
            Text(title)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .fontWeight(.semibold)
        }
    }
}
