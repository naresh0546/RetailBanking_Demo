# Retail Banking Demo iOS Application

## Overview
A simplified retail banking application developed using SwiftUI. The application demonstrates modern iOS development practices, Clean Architecture, MVVM, asynchronous networking, dependency injection, and unit testing.

## Architecture

The application follows **Clean Architecture with MVVM**, separating presentation, business logic, and data access responsibilities.


### Technologies & Libraries

- **Swift 6 / SwiftUI** – Native UI development.
- **@Observable** – Modern observable state management.
- **MVVM** – Separation of UI and presentation logic.
- **URLSession** – Network communication.
- **Swift Concurrency (async/await)** – Asynchronous operations.
- **NavigationStack & TabView** – Navigation and tab-based layout.
- **Dependency Injection** – Initializer-based dependency management.
- **XCTest** – Unit testing.
- **iOS 17+** – Minimum deployment target.

No third-party dependencies are required.

## Key Design Decisions

1. Used Clean Architecture to maintain separation of concerns and testability.
2. Used MVVM to keep SwiftUI views lightweight.
3. Adopted `@Observable` instead of the older `ObservableObject` approach.
4. Used protocols and dependency injection to make repositories replaceable with mock implementations.
5. Used URLSession and async/await for networking.
6. Used mock banking account data to demonstrate account summaries without connecting to a real banking backend.
7. Supported light mode, dark mode, and system appearance.
8. Used XCTest and mock repositories to validate business logic independently of network availability.

## Build & Run Instructions

**Requirements**
- macOS with Xcode 27.
- iOS 17 or later.
- Swift 6 compatible toolchain.

**Steps**

1. Clone or download the project.
2. Open `RetailBanking.xcodeproj` in Xcode.
3. Select an iPhone simulator.
4. Select the `RetailBanking` scheme.
5. Build and run using `Cmd + R`.

Alternatively, run tests using `Cmd + U`.

## Demo Credentials

| Field | Value |
|---|---|
| Username | `testuser` |
| Password | `Password123` |

## API Integration

Customer information is retrieved from the JSONPlaceholder API:

`https://jsonplaceholder.typicode.com/users/1`

Bank account information is currently provided through mock data.

## Limitations

- Authentication is simulated and does not use a real banking authentication service.
- Banking account information is mock data.
- Payments and card management are demonstration features and do not process real transactions.
- No real banking backend or persistent customer database is integrated.
- Network integration uses a public demonstration API rather than a banking API.
