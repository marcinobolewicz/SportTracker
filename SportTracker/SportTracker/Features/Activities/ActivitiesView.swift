import SwiftUI

struct ActivitiesView: View {
    var body: some View {
        ContentUnavailableView(
            "No Activities",
            systemImage: "list.bullet",
            description: Text("Your recorded activities will appear here.")
        )
        .navigationTitle("Activities")
    }
}
