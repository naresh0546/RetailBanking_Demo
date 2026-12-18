//
//  AppCoordinator.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI
import Observation

enum AppRoute {
    case login
    case home
}

@Observable
@MainActor
final class AppCoordinator {
    var currentRoute: AppRoute = .login

    func showLogin() {
        currentRoute = .login
    }

    func showHome() {
        currentRoute = .home
    }

    func logout() {
        currentRoute = .login
    }
}
