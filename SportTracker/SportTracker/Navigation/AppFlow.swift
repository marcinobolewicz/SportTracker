import SwiftUI

enum AppFlow: Equatable {
    case main
}

@MainActor
@Observable
final class AppRouter {
    var flow: AppFlow = .main
    var navigationPath = NavigationPath()

    func navigate(to route: AppRoute) {
        navigationPath.append(route)
    }

    func pop() {
        guard !navigationPath.isEmpty else { return }
        navigationPath.removeLast()
    }

    func popToRoot() {
        navigationPath = NavigationPath()
    }
}
