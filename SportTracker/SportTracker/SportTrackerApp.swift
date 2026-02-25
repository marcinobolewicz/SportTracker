import SwiftUI
import SwiftData

@main
struct SportTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: Activity.self)
    }
}
