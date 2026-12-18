//
//  AppRootView.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI

struct AppRootView: View {
    @Environment(AppCoordinator.self)
    private var coordinator

    let container: AppContainer

    var body: some View {

        Group {
            switch coordinator.currentRoute {

            case .login:
                LoginView(
                    loginUseCase: container.loginUseCase,
                    onLoginSuccess: {
                        coordinator.showHome()
                    }
                )

            case .home:
                MainTabView(
                    container: container
                )
            }
        }
    }
}
