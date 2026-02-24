import SwiftUI

struct TrackActivityView: View {
    var body: some View {
        ContentUnavailableView(
            "Track Activity",
            systemImage: "location.fill",
            description: Text("GPS tracking will be available here.")
        )
        .navigationTitle("Track Activity")
    }
}
