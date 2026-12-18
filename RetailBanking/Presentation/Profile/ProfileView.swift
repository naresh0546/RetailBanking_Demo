//
//  ProfileView.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI

struct ProfileView: View {
    let customer: Customer
    let onLogout: () -> Void

    @Environment(AppearanceManager.self) private var appearanceManager

    var body: some View {
        @Bindable var appearanceManager = appearanceManager
        
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {

                    // MARK: - Profile Header
                    VStack(spacing: 12) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 90, height: 90)
                            .foregroundStyle(.blue)

                        Text(customer.name)
                            .font(.title2.bold())
                            .foregroundStyle(.primary)

                        Text("@\(customer.username)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)

                    // MARK: - Personal Information
                    VStack(alignment: .leading, spacing: 18) {

                        Text("Personal Information")
                            .font(.headline)

                        ProfileInfoRow(
                            title: "Customer ID",
                            value: "\(customer.id)",
                            icon: "person.text.rectangle"
                        )

                        Divider()

                        ProfileInfoRow(
                            title: "Full Name",
                            value: customer.name,
                            icon: "person"
                        )

                        Divider()

                        ProfileInfoRow(
                            title: "Username",
                            value: customer.username,
                            icon: "at"
                        )

                        Divider()

                        ProfileInfoRow(
                            title: "Email Address",
                            value: customer.email,
                            icon: "envelope"
                        )
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 16)
                    )

                    // MARK: - Appearance Settings

                    VStack(alignment: .leading, spacing: 16) {

                        Label("Appearance", systemImage: "moon.stars")
                            .font(.headline)

                        Text("Choose how the app looks on your device.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Picker(
                            "Appearance",
                            selection: $appearanceManager.selectedAppearance
                        ) {
                            ForEach(AppAppearance.allCases) { appearance in
                                Text(appearance.rawValue)
                                    .tag(appearance)
                            }
                        }
                        .pickerStyle(.segmented)
                        .accessibilityIdentifier("profile.appearancePicker")
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 16)
                    )

                    // MARK: - Logout

                    Button(role: .destructive) {
                        onLogout()
                    } label: {
                        Label(
                            "Logout",
                            systemImage: "rectangle.portrait.and.arrow.right"
                        )
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                    }
                    .buttonStyle(.bordered)
                    .accessibilityIdentifier("profile.logoutButton")
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("My Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Profile Information Row

private struct ProfileInfoRow: View {

    let title: String
    let value: String
    let icon: String

    var body: some View {
        HStack(spacing: 12) {

            Image(systemName: icon)
                .foregroundStyle(.blue)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 4) {

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(value)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .textSelection(.enabled)
            }

            Spacer()
        }
    }
}
