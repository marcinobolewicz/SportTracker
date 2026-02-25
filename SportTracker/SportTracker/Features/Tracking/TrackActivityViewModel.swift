import CoreLocation
import SwiftData

enum TrackingButtonState {
    case denied
    case needsAuthorization
    case ready
    case tracking
}

@MainActor
@Observable
final class TrackActivityViewModel {
    private(set) var routePoints: [RoutePoint] = []
    private(set) var distance: Double = 0
    private(set) var isTracking = false
    private(set) var elapsedTime: TimeInterval = 0

    var buttonState: TrackingButtonState {
        switch locationService.authorizationStatus {
        case .denied: return .denied
        case .notDetermined: return .needsAuthorization
        case .authorizedWhenInUse, .authorizedAlways:
            return isTracking ? .tracking : .ready
        }
    }

    var formattedTime: String {
        let total = Int(elapsedTime)
        let hours = total / 3600
        let minutes = (total % 3600) / 60
        let seconds = total % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }

    var formattedDistance: String {
        let km = distance / 1000
        return String(format: "%.2f km", km)
    }

    private let locationService: LocationServiceProtocol
    private let modelContext: ModelContext
    private var trackingTask: Task<Void, Never>?
    private var timerTask: Task<Void, Never>?
    private var startDate: Date?

    init(locationService: LocationServiceProtocol, modelContext: ModelContext) {
        self.locationService = locationService
        self.modelContext = modelContext
    }

    func requestAuthorization() {
        locationService.requestAuthorization()
    }

    func startTracking() {
        guard !isTracking else { return }
        isTracking = true
        startDate = .now
        routePoints = []
        distance = 0
        elapsedTime = 0

        locationService.startTracking()
        startListeningForLocations()
        startTimer()
    }

    func stopTracking() {
        guard isTracking else { return }
        isTracking = false
        locationService.stopTracking()
        trackingTask?.cancel()
        timerTask?.cancel()
        trackingTask = nil
        timerTask = nil
        saveActivity()
    }

    private func startListeningForLocations() {
        trackingTask = Task { [weak self] in
            guard let self else { return }
            for await location in locationService.locations {
                guard !Task.isCancelled else { break }
                appendLocation(location)
            }
        }
    }

    private func appendLocation(_ location: CLLocation) {
        let point = RoutePoint(location: location)
        updateDistance(to: point)
        routePoints.append(point)
    }

    private func updateDistance(to newPoint: RoutePoint) {
        guard let last = routePoints.last else { return }
        let lastLocation = CLLocation(latitude: last.latitude, longitude: last.longitude)
        let newLocation = CLLocation(latitude: newPoint.latitude, longitude: newPoint.longitude)
        distance += lastLocation.distance(from: newLocation)
    }

    private func startTimer() {
        timerTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                guard let self, let startDate = self.startDate else { break }
                self.elapsedTime = Date.now.timeIntervalSince(startDate)
            }
        }
    }

    private func saveActivity() {
        guard let startDate, !routePoints.isEmpty else { return }
        let activity = Activity(name: "Activity", startDate: startDate)
        activity.routePoints = routePoints
        activity.distance = distance
        activity.finish()
        modelContext.insert(activity)
        try? modelContext.save()
    }
}
