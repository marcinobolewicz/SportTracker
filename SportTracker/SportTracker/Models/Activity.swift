import Foundation
import SwiftData

@Model
final class Activity {
    var name: String
    var startDate: Date
    var endDate: Date?
    var distance: Double
    var routePoints: [RoutePoint]

    var duration: TimeInterval {
        let end = endDate ?? .now
        return end.timeIntervalSince(startDate)
    }

    var isActive: Bool {
        endDate == nil
    }

    init(name: String, startDate: Date = .now) {
        self.name = name
        self.startDate = startDate
        self.endDate = nil
        self.distance = 0
        self.routePoints = []
    }

    func addPoint(_ point: RoutePoint) {
        routePoints.append(point)
    }

    func finish() {
        endDate = .now
    }
}
