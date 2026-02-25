# SportTracker — Architecture & Code Guidelines

## Architecture Overview

- **Pattern**: MVVM with `@Observable` ViewModels
- **Navigation**: Centralized router (`AppRouter`) with `NavigationPath` and `AppRoute` enum
- **Data**: SwiftData for local persistence
- **DI**: Protocol-based dependency injection via `@Environment`
- **Theme**: Design token system (`AppTheme`) injected at root level

## Project Structure

```
SportTracker/
├── SportTrackerApp.swift        App entry point, DI root
├── Navigation/                  Router, flow, route definitions
├── Features/                    Feature modules (Home, Tracking, Activities)
│   └── <Feature>/
│       ├── <Feature>View.swift
│       └── <Feature>ViewModel.swift
├── Models/                      Domain models, SwiftData schemas
├── Services/                    Business logic behind protocols
└── Theme/                       Design tokens (colors, spacing, radius)
```

## Code Guidelines

### General
- No comments — code must be self-documenting
- Methods: max 10 lines, single responsibility
- Name things clearly: prefer `startTracking()` over `start()`
- One type per file, filename matches type name

### Swift Concurrency
- Mark all UI-bound classes `@MainActor`
- Use `AsyncStream` for continuous data flows (e.g. location updates)
- All value types conform to `Sendable`
- Use structured concurrency (`Task`, `AsyncStream`) over callbacks

### Testability
- Every service has a protocol (`LocationServiceProtocol`)
- ViewModels depend on protocols, not concrete types
- Keep side effects at the edges (services), pure logic in models
- Prefer value types (`struct`, `enum`) over reference types where possible

### SwiftUI
- Use `@Observable` (not `ObservableObject`) for ViewModels and shared state
- Inject dependencies via `@Environment`, not init parameters for shared services
- Extract subviews into computed properties or small structs
- Use `@State` for local view state only

### Navigation
- `AppRouter` owns `NavigationPath` — single source of truth
- `AppFlow` enum controls top-level flow (main, auth in future)
- `AppRoute` enum defines all push destinations
- Views call `router.navigate(to:)` — never manipulate path directly

### Theme
- All visual constants come from `AppTheme` tokens
- No magic numbers in views — use `theme.spacing.*`, `theme.radius.*`, `theme.iconSize.*`
- Colors from `theme.colors.*` — never hardcode `Color(.systemBlue)` in views

### Preparing for Scale
- Services behind protocols → easy to swap (mock, cached, remote)
- `AppFlow` extensible for auth flow without touching existing code
- SwiftData models ready for CloudKit sync (avoid unsupported types)
- Keep features independent — each feature folder is self-contained
