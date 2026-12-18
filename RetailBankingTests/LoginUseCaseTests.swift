//
//  LoginUseCaseTests.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 18/12/26.
//

import XCTest
@testable import RetailBanking

final class LoginUseCaseTests: XCTestCase {
    // MARK: - Valid Login
    func testLoginWithValidCredentialsSucceeds() async throws {
        let mockRepository = MockLoginRepository(shouldSucceed: true)

        let sut = await LoginUseCase(loginRepository: mockRepository)
        let result = try await sut.execute(username: "testuser", password: "Password123")
   
        XCTAssertTrue(result)
    }

    // MARK: - Invalid Login
    func testLoginWithInvalidCredentialsThrowsError() async {
        let mockRepository = MockLoginRepository(shouldSucceed: false)

        let sut = await LoginUseCase(loginRepository: mockRepository)

        do {
            _ = try await sut.execute(username: "wronguser", password: "WrongPassword")
            XCTFail("Expected invalid credentials error")
        } catch let error as LoginError {
            XCTAssertEqual(error, .invalidCredentials)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }

    // MARK: - Empty Username
    func testLoginWithEmptyUsernameThrowsError() async {
        let mockRepository = MockLoginRepository(shouldSucceed: true)

        let sut = await LoginUseCase(loginRepository: mockRepository)

        do {
            _ = try await sut.execute(username: "", password: "Password123")
            XCTFail("Expected empty username error")
        } catch let error as LoginError {
            XCTAssertEqual(error, .emptyUsername)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }

    // MARK: - Empty Password
    func testLoginWithEmptyPasswordThrowsError() async {

        let mockRepository = MockLoginRepository(shouldSucceed: true)

        let sut = await LoginUseCase(loginRepository: mockRepository)

        do {
            _ = try await sut.execute(username: "testuser", password: "")
            XCTFail("Expected empty password error")
        } catch let error as LoginError {
            XCTAssertEqual(error, .emptyPassword)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
}

// MARK: - Mock Login Repository
private struct MockLoginRepository: LoginRepositoryProtocol {
    let shouldSucceed: Bool
    func login(username: String, password: String) async throws -> Bool {
        shouldSucceed
    }

    func logout() { }
}
