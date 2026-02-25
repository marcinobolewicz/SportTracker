import SwiftUI

struct SpacingTokens: Sendable {
    let xs: CGFloat
    let sm: CGFloat
    let md: CGFloat
    let lg: CGFloat
    let xl: CGFloat

    nonisolated init(
        xs: CGFloat = 4,
        sm: CGFloat = 8,
        md: CGFloat = 16,
        lg: CGFloat = 24,
        xl: CGFloat = 32
    ) {
        self.xs = xs
        self.sm = sm
        self.md = md
        self.lg = lg
        self.xl = xl
    }
}

struct RadiusTokens: Sendable {
    let sm: CGFloat
    let md: CGFloat
    let lg: CGFloat

    nonisolated init(
        sm: CGFloat = 8,
        md: CGFloat = 12,
        lg: CGFloat = 16
    ) {
        self.sm = sm
        self.md = md
        self.lg = lg
    }
}

struct IconSize {
    let sm: CGFloat
    let md: CGFloat
    let lg: CGFloat
    let hero: CGFloat

    nonisolated init(
        sm: CGFloat = 20,
        md: CGFloat = 28,
        lg: CGFloat = 44,
        hero: CGFloat = 64
    ) {
        self.sm = sm
        self.md = md
        self.lg = lg
        self.hero = hero
    }
}
