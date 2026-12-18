//
//  LoginView.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 17/12/26.
//

import SwiftUI

struct LoginView: View {
    @State private var viewModel: LoginViewModel

    private let onLoginSuccess: () -> Void

    @FocusState private var isPasswordFocused: Bool

    init(
        loginUseCase: LoginUseCase,
        onLoginSuccess: @escaping () -> Void
    ) {
        _viewModel = State(
            initialValue: LoginViewModel(
                loginUseCase: loginUseCase
            )
        )

        self.onLoginSuccess = onLoginSuccess
    }

    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            // Banking Logo
            Image(systemName: "building.columns.fill")
                .font(.system(size: 55))
                .foregroundStyle(.blue)

            VStack(spacing: 8) {
                Text("Welcome to KPMG Bank")
                    .font(.title.bold())

                Text("Login to access your account")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            // Login Form
            VStack(spacing: 16) {

                TextField(
                    "Username",
                    text: $viewModel.username
                )
                .textContentType(.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.default)
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .accessibilityLabel("Username")

                SecureField(
                    "Password",
                    text: $viewModel.password
                )
                .textContentType(.password)
                .focused($isPasswordFocused)
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .accessibilityLabel("Password")

                // Error Message
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .accessibilityLabel(errorMessage)
                }

                // Login Button
                Button {
                    Task {
                        isPasswordFocused = false

                        let success = await viewModel.login()

                        if success {
                            onLoginSuccess()
                        }
                    }
                } label: {

                    HStack {
                        if viewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("Login")
                                .fontWeight(.semibold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundStyle(.white)
                    .background(Color.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .disabled(viewModel.isLoading)
                .accessibilityHint("Signs in using the mock credentials")
            }

            Spacer()

            Text("Demo credentials: testuser / Password123")
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(24)
        .background(Color(.systemBackground))
    }
}
