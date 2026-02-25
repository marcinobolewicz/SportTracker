import CoreLocation

@MainActor
@Observable
final class LocationService: LocationServiceProtocol {
    private(set) var authorizationStatus: LocationAuthorizationStatus = .notDetermined
    private(set) var locations: AsyncStream<CLLocation> = AsyncStream { $0.finish() }

    private let manager = CLLocationManager()
    private let delegate: LocationDelegate
    private var continuation: AsyncStream<CLLocation>.Continuation?

    init() {
        delegate = LocationDelegate()
        manager.delegate = delegate
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.activityType = .fitness
        manager.pausesLocationUpdatesAutomatically = false
        authorizationStatus = LocationAuthorizationStatus(manager.authorizationStatus)

        delegate.onAuthorizationChanged = { [weak self] status in
            self?.authorizationStatus = status
        }
        delegate.onLocationsReceived = { [weak self] locations in
            for location in locations {
                self?.continuation?.yield(location)
            }
        }
    }

    func requestAuthorization() {
        manager.requestWhenInUseAuthorization()
    }

    func startTracking() {
        let (stream, continuation) = AsyncStream<CLLocation>.makeStream()
        self.locations = stream
        self.continuation = continuation
        manager.allowsBackgroundLocationUpdates = true
        manager.startUpdatingLocation()
    }

    func stopTracking() {
        manager.stopUpdatingLocation()
        manager.allowsBackgroundLocationUpdates = false
        continuation?.finish()
        continuation = nil
    }
}

private final class LocationDelegate: NSObject, CLLocationManagerDelegate {
    var onAuthorizationChanged: (@MainActor (LocationAuthorizationStatus) -> Void)?
    var onLocationsReceived: (@MainActor ([CLLocation]) -> Void)?

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = LocationAuthorizationStatus(manager.authorizationStatus)
        Task { @MainActor in
            onAuthorizationChanged?(status)
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        Task { @MainActor in
            onLocationsReceived?(locations)
        }
    }
}
