//
//  MainTabView.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI

enum MainTab: Hashable {
    case home
    case payments
    case cards
    case profile
}

struct MainTabView: View {
    @Environment(AppCoordinator.self) private var coordinator

    @State private var selectedTab: MainTab = .home
    @State private var homeViewModel: HomeViewModel

    private let loginUseCase: LoginUseCase

    init(container: AppContainer) {
        _homeViewModel = State(
            initialValue: HomeViewModel(
                getCustomerUseCase: container.getCustomerUseCase
            )
        )

        loginUseCase = container.loginUseCase
    }

    var body: some View {
        TabView(selection: $selectedTab) {

            // Actual Home screen
            HomeView(viewModel: homeViewModel)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(MainTab.home)

            Text("Payments Screen")
                .tabItem {
                    Label("Payments", systemImage: "arrow.left.arrow.right")
                }
                .tag(MainTab.payments)

            Text("Cards Screen")
                .tabItem {
                    Label("Cards", systemImage: "creditcard.fill")
                }
                .tag(MainTab.cards)

            Group {
                if let customer = homeViewModel.customer {
                    ProfileView(
                        customer: customer,
                        onLogout: logout
                    )
                } else if homeViewModel.isLoading {
                    ProgressView("Loading profile...")
                } else {
                    VStack(spacing: 12) {
                        Text("Customer information unavailable")

                        Button("Retry") {
                            Task {
                                await homeViewModel.retry()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
            }
            .tabItem {
                Label("Profile", systemImage: "person.fill")
            }
            .tag(MainTab.profile)
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(MainTab.profile)
        }
    }

    private func logout() {
        loginUseCase.logout()
        selectedTab = .home
        coordinator.logout()
    }
}
