//
//  CustomerHeaderView.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI

struct CustomerHeaderView: View {

    let customer: Customer

    var body: some View {

        VStack(alignment: .leading, spacing: 10) {

            Text("Welcome back,")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(customer.name)
                .font(.title.bold())
                .accessibilityAddTraits(.isHeader)

            HStack(spacing: 6) {

                Image(systemName: "person.circle")

                Text("@\(customer.username)")
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            HStack(spacing: 6) {

                Image(systemName: "envelope")

                Text(customer.email)
            }
            .font(.footnote)
            .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
