import CoreLocation

enum LocationAuthorizationStatus: Sendable {
    case notDetermined
    case denied
    case authorizedWhenInUse
    case authorizedAlways

    init(_ status: CLAuthorizationStatus) {
        switch status {
        case .notDetermined: self = .notDetermined
        case .denied, .restricted: self = .denied
        case .authorizedWhenInUse: self = .authorizedWhenInUse
        case .authorizedAlways: self = .authorizedAlways
        @unknown default: self = .denied
        }
    }
}

@MainActor
protocol LocationServiceProtocol: AnyObject {
    var authorizationStatus: LocationAuthorizationStatus { get }
    var locations: AsyncStream<CLLocation> { get }
    func requestAuthorization()
    func startTracking()
    func stopTracking()
}
