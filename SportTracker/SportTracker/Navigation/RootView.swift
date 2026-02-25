import SwiftUI
import SwiftData

struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var router = AppRouter()
    @State private var theme = AppTheme.default
    @State private var locationService = LocationService()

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
            TrackActivityView(
                locationService: locationService,
                modelContext: modelContext
            )
        case .activities:
            ActivitiesView()
        case .activityDetail(let id):
            activityDetailView(for: id)
        }
    }

    @ViewBuilder
    private func activityDetailView(for id: PersistentIdentifier) -> some View {
        if let activity = modelContext.model(for: id) as? Activity {
            ActivityDetailView(activity: activity)
        } else {
            ContentUnavailableView(
                "Activity Not Found",
                systemImage: "exclamationmark.triangle"
            )
        }
    }
}
