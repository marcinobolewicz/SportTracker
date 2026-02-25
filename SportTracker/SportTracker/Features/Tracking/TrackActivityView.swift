import SwiftUI
import SwiftData

struct TrackActivityView: View {
    @Environment(AppTheme.self) private var theme
    @State private var viewModel: TrackActivityViewModel

    init(locationService: LocationServiceProtocol, modelContext: ModelContext) {
        _viewModel = State(initialValue: TrackActivityViewModel(
            locationService: locationService,
            modelContext: modelContext
        ))
    }

    var body: some View {
        VStack(spacing: theme.spacing.lg) {
            Spacer()
            timerDisplay
            statsRow
            Spacer()
            trackingButton
        }
        .padding(theme.spacing.xl)
        .navigationTitle("Track Activity")
    }

    private var timerDisplay: some View {
        Text(viewModel.formattedTime)
            .font(.system(size: 48, weight: .bold, design: .monospaced))
            .foregroundStyle(theme.colors.textPrimary)
    }

    private var statsRow: some View {
        HStack(spacing: theme.spacing.xl) {
            StatView(
                title: "Distance",
                value: viewModel.formattedDistance,
                theme: theme
            )
            StatView(
                title: "Points",
                value: "\(viewModel.routePoints.count)",
                theme: theme
            )
        }
    }

    @ViewBuilder
    private var trackingButton: some View {
        switch viewModel.buttonState {
        case .denied:
            ContentUnavailableView(
                "Location Access Denied",
                systemImage: "location.slash",
                description: Text("Enable location access in Settings.")
            )
        case .needsAuthorization:
            Button("Enable Location") {
                viewModel.requestAuthorization()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        case .tracking:
            Button("Stop") {
                viewModel.stopTracking()
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .controlSize(.large)
        case .ready:
            Button("Start") {
                viewModel.startTracking()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
    }
}

private struct StatView: View {
    let title: String
    let value: String
    let theme: AppTheme

    var body: some View {
        VStack(spacing: theme.spacing.xs) {
            Text(value)
                .font(.title2.bold())
                .foregroundStyle(theme.colors.textPrimary)
            Text(title)
                .font(.caption)
                .foregroundStyle(theme.colors.textSecondary)
        }
    }
}
