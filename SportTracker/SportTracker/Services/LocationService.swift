import CoreLocation

@MainActor
@Observable
final class LocationService: NSObject, LocationServiceProtocol {
    private(set) var authorizationStatus: LocationAuthorizationStatus = .notDetermined
    private(set) var locations: AsyncStream<CLLocation> = AsyncStream { $0.finish() }

    private let manager = CLLocationManager()
    private var continuation: AsyncStream<CLLocation>.Continuation?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.activityType = .fitness
        manager.allowsBackgroundLocationUpdates = true
        manager.pausesLocationUpdatesAutomatically = false
        authorizationStatus = LocationAuthorizationStatus(manager.authorizationStatus)
    }

    func requestAuthorization() {
        manager.requestWhenInUseAuthorization()
    }

    func startTracking() {
        let (stream, continuation) = AsyncStream<CLLocation>.makeStream()
        self.locations = stream
        self.continuation = continuation
        manager.startUpdatingLocation()
    }

    func stopTracking() {
        manager.stopUpdatingLocation()
        continuation?.finish()
        continuation = nil
    }
}

extension LocationService: CLLocationManagerDelegate {
    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = LocationAuthorizationStatus(manager.authorizationStatus)
        MainActor.assumeIsolated {
            self.authorizationStatus = status
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        MainActor.assumeIsolated {
            for location in locations {
                self.continuation?.yield(location)
            }
        }
    }
}
