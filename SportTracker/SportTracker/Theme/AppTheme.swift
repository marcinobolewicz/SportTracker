import SwiftUI

@MainActor
@Observable
final class AppTheme {
    var colors: ColorTokens
    var spacing: SpacingTokens
    var radius: RadiusTokens
    var iconSize: IconSize

    init(
        colors: ColorTokens,
        spacing: SpacingTokens = SpacingTokens(),
        radius: RadiusTokens = RadiusTokens(),
        iconSize: IconSize = IconSize()
    ) {
        self.colors = colors
        self.spacing = spacing
        self.radius = radius
        self.iconSize = iconSize
    }
}

extension AppTheme {
    static let `default` = AppTheme(
        colors: ColorTokens(
            primary: Color(.systemBlue),
            primaryForeground: .white,
            accent: Color(.systemOrange),
            background: Color(.systemBackground),
            surface: Color(.secondarySystemBackground),
            textPrimary: Color(.label),
            textSecondary: Color(.secondaryLabel),
            border: Color(.separator)
        )
    )
}
