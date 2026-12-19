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

No third-party dependencies are used.

## Key Design Decisions

1. Used Clean Architecture to maintain separation of concerns and testability.
2. Used MVVM to keep SwiftUI views lightweight.
3. Adopted `@Observable` instead of the older `ObservableObject` approach.
4. Used protocols and dependency injection to make repositories replaceable with mock implementations.
5. Used URLSession and async/await for networking.
6. Used mock banking account data to demonstrate account summary.
7. Supported light mode, dark mode, and system appearance.
8. Used XCTest and mock repositories to validate business logic independently of network availability.

## Demo Credentials

| Field | Value |
|---|---|
| Username | `testuser` |
| Password | `Password123` |

## API Integration

Customer information is retrieved from the JSONPlaceholder API:

`https://jsonplaceholder.typicode.com/users/`

Bank account information is currently provided through mock data.
