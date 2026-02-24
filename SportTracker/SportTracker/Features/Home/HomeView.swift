import SwiftUI

struct HomeView: View {
    @Environment(AppRouter.self) private var router
    @Environment(AppTheme.self) private var theme

    var body: some View {
        VStack(spacing: theme.spacing.xl) {
            Spacer()
            logo
            Spacer()
            actionButtons
            Spacer()
        }
        .padding(.horizontal, theme.spacing.xl)
    }

    private var logo: some View {
        VStack(spacing: theme.spacing.sm) {
            Image(systemName: "figure.run")
                .font(.system(size: theme.iconSize.hero))
                .foregroundStyle(theme.colors.accent)
            Text("SportTracker")
                .font(.largeTitle.bold())
                .foregroundStyle(theme.colors.textPrimary)
        }
    }

    private var actionButtons: some View {
        VStack(spacing: theme.spacing.md) {
            Button { router.navigate(to: .trackActivity) } label: {
                Label("Track Activity", systemImage: "location.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Button { router.navigate(to: .activities) } label: {
                Label("Activities", systemImage: "list.bullet")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)
        }
    }
}
