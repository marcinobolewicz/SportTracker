import SwiftUI
import SwiftData

struct ActivitiesView: View {
    @Environment(AppRouter.self) private var router
    @Environment(AppTheme.self) private var theme
    @Query(sort: \Activity.startDate, order: .reverse) private var activities: [Activity]

    var body: some View {
        Group {
            if activities.isEmpty {
                emptyState
            } else {
                activityList
            }
        }
        .navigationTitle("Activities")
    }

    private var emptyState: some View {
        ContentUnavailableView(
            "No Activities",
            systemImage: "figure.run",
            description: Text("Your recorded activities will appear here.")
        )
    }

    private var activityList: some View {
        List(activities) { activity in
            Button {
                router.navigate(to: .activityDetail(activity.persistentModelID))
            } label: {
                ActivityRowView(activity: activity, theme: theme)
            }
        }
    }
}

private struct ActivityRowView: View {
    let activity: Activity
    let theme: AppTheme

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.xs) {
            Text(activity.name)
                .font(.headline)
                .foregroundStyle(theme.colors.textPrimary)
            HStack(spacing: theme.spacing.md) {
                Label(formattedDate, systemImage: "calendar")
                Label(formattedDistance, systemImage: "point.bottomleft.forward.to.point.topright.scurvepath")
                Label(formattedDuration, systemImage: "clock")
            }
            .font(.caption)
            .foregroundStyle(theme.colors.textSecondary)
        }
        .padding(.vertical, theme.spacing.xs)
    }

    private var formattedDate: String {
        activity.startDate.formatted(date: .abbreviated, time: .shortened)
    }

    private var formattedDistance: String {
        String(format: "%.2f km", activity.distance / 1000)
    }

    private var formattedDuration: String {
        let total = Int(activity.duration)
        let hours = total / 3600
        let minutes = (total % 3600) / 60
        if hours > 0 {
            return "\(hours)h \(minutes)m"
        }
        return "\(minutes)m"
    }
}
