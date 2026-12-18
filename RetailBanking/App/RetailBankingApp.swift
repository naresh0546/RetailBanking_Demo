//
//  RetailBankingApp.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI

@main
struct RetailBankingApp: App {
    @State private var appCoordinator = AppCoordinator()
    @State private var appContainer = AppContainer()
    @State private var appearanceManager = AppearanceManager()

    var body: some Scene {
        WindowGroup {
            AppRootView(container: appContainer)
                .environment(appCoordinator)
                .environment(appearanceManager)
                .preferredColorScheme(
                    appearanceManager.selectedAppearance.colorScheme
                )
        }
    }
}
