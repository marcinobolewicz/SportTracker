import SwiftUI

struct RootView: View {
    @State private var router = AppRouter()
    @State private var theme = AppTheme.default

    var body: some View {
        switch router.flow {
        case .main:
            NavigationStack(path: $router.navigationPath) {
                HomeView()
                    .navigationDestination(for: AppRoute.self) { route in
                        destination(for: route)
                    }
            }
            .environment(router)
            .environment(theme)
        }
    }

    @ViewBuilder
    private func destination(for route: AppRoute) -> some View {
        switch route {
        case .trackActivity:
            TrackActivityView()
        case .activities:
            ActivitiesView()
        }
    }
}
