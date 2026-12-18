//
//  GetCustomerUseCaseTests.swift
//  RetailBanking
//
//  Created by Naresh Kumar on 18/12/26.
//

import XCTest
@testable import RetailBanking

final class GetCustomerUseCaseTests: XCTestCase {
    // MARK: - Successful Customer Retrieval
    func testFetchCustomerReturnsExpectedCustomer() async throws {
        let expectedCustomer = Customer(
            id: 1,
            name: "Leanne Graham",
            username: "Bret",
            email: "Sincere@april.biz"
        )

        let mockRepository = await MockCustomerRepository(result: .success(expectedCustomer))
        let sut = await GetCustomerUseCase(customerRepository: mockRepository)
        let customer = try await sut.execute()
 
        XCTAssertEqual(customer.id, 1)
        XCTAssertEqual(customer.name, "Leanne Graham")
        XCTAssertEqual(customer.username, "Bret")
        XCTAssertEqual(customer.email, "Sincere@april.biz")
    }

    // MARK: - Customer Retrieval Failure
    func testFetchCustomerThrowsErrorWhenAPIRequestFails() async {
        let mockRepository = await MockCustomerRepository(result: .failure(MockCustomerError.apiFailure))
        let sut = await GetCustomerUseCase(customerRepository: mockRepository)

        do {
            _ = try await sut.execute()
            XCTFail("Expected API failure")
        } catch let error as MockCustomerError {
            XCTAssertEqual(error, .apiFailure)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
}

// MARK: - HomeViewModel Success State

@MainActor
func testHomeViewModelUpdatesCustomerOnSuccess() async {
    let expectedCustomer = Customer(
        id: 1,
        name: "Leanne Graham",
        username: "Bret",
        email: "Sincere@april.biz"
    )

    let mockRepository = MockCustomerRepository(result: .success(expectedCustomer))
    let useCase = GetCustomerUseCase(customerRepository: mockRepository)
    let viewModel = HomeViewModel(getCustomerUseCase: useCase)
    
    await viewModel.loadCustomer()

    XCTAssertEqual(viewModel.customer, expectedCustomer)
    XCTAssertNil(viewModel.errorMessage)
    XCTAssertFalse(viewModel.isLoading)
}

// MARK: - HomeViewModel Failure State
@MainActor
func testHomeViewModelUpdatesErrorOnFailure() async {
    let mockRepository = MockCustomerRepository(result: .failure(.apiFailure))
    let useCase = GetCustomerUseCase(customerRepository: mockRepository)
    let viewModel = HomeViewModel(getCustomerUseCase: useCase)
    await viewModel.loadCustomer()

    XCTAssertNil(viewModel.customer)
    XCTAssertEqual(
        viewModel.errorMessage,
        "Unable to fetch customer information."
    )
    XCTAssertFalse(viewModel.isLoading)
}

// MARK: - Mock Customer Repository
private final class MockCustomerRepository: CustomerRepositoryProtocol {
    private let result: Result<Customer, MockCustomerError>
    init(result: Result<Customer, MockCustomerError>) {
        self.result = result
    }
    
    func fetchCustomer() async throws -> Customer {
        try result.get()
    }
}

// MARK: - Mock Error
private enum MockCustomerError: LocalizedError, Equatable, Sendable {
    case apiFailure

    var errorDescription: String? {
        switch self {
        case .apiFailure:
            return "Unable to fetch customer information."
        }
    }
}
