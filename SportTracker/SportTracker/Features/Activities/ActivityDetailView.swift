import SwiftUI
import MapKit
import SwiftData

struct ActivityDetailView: View {
    @Environment(AppTheme.self) private var theme
    let activity: Activity

    var body: some View {
        VStack(spacing: 0) {
            routeMap
            statsPanel
        }
        .navigationTitle(activity.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var routeMap: some View {
        Map {
            if let polyline = routePolyline {
                MapPolyline(polyline)
                    .stroke(.blue, lineWidth: 4)
            }
            if let start = activity.routePoints.first {
                Annotation("Start", coordinate: start.coordinate) {
                    Image(systemName: "flag.fill")
                        .foregroundStyle(.green)
                }
            }
            if let end = activity.routePoints.last, activity.routePoints.count > 1 {
                Annotation("Finish", coordinate: end.coordinate) {
                    Image(systemName: "flag.checkered")
                        .foregroundStyle(.red)
                }
            }
        }
        .mapStyle(.standard(elevation: .realistic))
    }

    private var statsPanel: some View {
        HStack(spacing: theme.spacing.xl) {
            StatItem(title: "Distance", value: formattedDistance, theme: theme)
            StatItem(title: "Duration", value: formattedDuration, theme: theme)
            StatItem(title: "Points", value: "\(activity.routePoints.count)", theme: theme)
        }
        .padding(theme.spacing.md)
        .background(theme.colors.surface)
    }

    private var routePolyline: MKPolyline? {
        guard activity.routePoints.count > 1 else { return nil }
        let coordinates = activity.routePoints.map(\.coordinate)
        return MKPolyline(coordinates: coordinates, count: coordinates.count)
    }

    private var formattedDistance: String {
        String(format: "%.2f km", activity.distance / 1000)
    }

    private var formattedDuration: String {
        let total = Int(activity.duration)
        let hours = total / 3600
        let minutes = (total % 3600) / 60
        let seconds = total % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
}

private struct StatItem: View {
    let title: String
    let value: String
    let theme: AppTheme

    var body: some View {
        VStack(spacing: theme.spacing.xs) {
            Text(value)
                .font(.headline)
                .foregroundStyle(theme.colors.textPrimary)
            Text(title)
                .font(.caption)
                .foregroundStyle(theme.colors.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}
