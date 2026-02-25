import Foundation
import CoreLocation

struct RoutePoint: Codable, Hashable, Sendable {
    let latitude: Double
    let longitude: Double
    let altitude: Double
    let timestamp: Date

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    init(location: CLLocation) {
        self.latitude = location.coordinate.latitude
        self.longitude = location.coordinate.longitude
        self.altitude = location.altitude
        self.timestamp = location.timestamp
    }

    init(latitude: Double, longitude: Double, altitude: Double = 0, timestamp: Date = .now) {
        self.latitude = latitude
        self.longitude = longitude
        self.altitude = altitude
        self.timestamp = timestamp
    }
}
