import Foundation
import SwiftData

enum AppRoute: Hashable {
    case trackActivity
    case activities
    case activityDetail(PersistentIdentifier)
}
