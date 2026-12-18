//
//  HomeView.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI

struct HomeView: View {

    @State private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.isLoading && viewModel.customer == nil {

                    ProgressView("Loading customer information...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                } else if let errorMessage = viewModel.errorMessage,
                          viewModel.customer == nil {

                    errorView(errorMessage)

                } else if let customer = viewModel.customer {

                    customerContent(customer)

                } else {

                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .navigationTitle("Account Summary")
            .navigationBarTitleDisplayMode(.inline)
        }
        .task {
            await viewModel.loadCustomer()
        }
    }

    // MARK: - Customer Content

    private func customerContent(
        _ customer: Customer
    ) -> some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 20) {

                CustomerHeaderView(customer: customer)

                Text("My Accounts")
                    .font(.title2.bold())

                ForEach(viewModel.accounts) { account in

                    NavigationLink {
                        AccountDetailsView(account: account)
                    } label: {
                        AccountCardView(account: account)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .refreshable {
            await viewModel.refreshCustomer()
        }
    }

    // MARK: - Error View

    private func errorView(
        _ message: String
    ) -> some View {

        VStack(spacing: 16) {

            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 45))
                .foregroundStyle(.secondary)

            Text("Unable to Load Customer")
                .font(.headline)

            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button {
                Task {
                    await viewModel.retry()
                }
            } label: {

                Label("Try Again", systemImage: "arrow.clockwise")
                    .fontWeight(.semibold)
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.isLoading)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
