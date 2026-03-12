# ClaraChallenge

An iOS app to search for music artists and explore their discography using the [Discogs API](https://www.discogs.com/developers).

---

## Requirements

- Xcode 16+
- iOS 17.0+
- Swift 6

No external dependencies — no SPM packages to resolve, no Pods to install.

---

## Setup

1. Clone the repository
2. Open `ClaraChallenge.xcodeproj` in Xcode
3. The Discogs API token is already present in `DiscogsConfig.swift` — no additional configuration is needed
4. Select a simulator running iOS 17 or later and press Run

> **Note on the API token:** The token is hardcoded for convenience during review. In a production app it would live in a `.xcconfig` file excluded from version control, or be injected at build time via a CI secret.

---

## Running Tests

```bash
xcodebuild test \
  -scheme ClaraChallenge \
  -destination 'platform=iOS Simulator,name=iPhone 16'
```

---

## Architecture

The project follows **Clean Architecture** principles, organized into layers with a strict unidirectional dependency rule: outer layers depend on inner ones, never the reverse.

```
Sources/
├── App/          # Entry point and dependency injection containers
├── Core/         # Shared infrastructure (API client, endpoints, config)
├── Data/         # DTOs, mappers, remote data source, repository implementations
├── Domain/       # Business models, repository protocols, use cases
└── Presentation/ # SwiftUI views, ViewModels, reusable components
```

### Layer responsibilities

**Domain** is the innermost layer with zero external dependencies. It owns:
- Domain models (`Artist`, `ArtistDetail`, `Album`, `PaginatedResult`, `AlbumFilter`)
- Repository protocols (`ArtistRepository`)
- Use cases (`SearchArtistsUseCase`, `GetDetailUseCase`, `GetAlbumsUseCase`)

**Data** implements the repository protocols defined in Domain. It handles:
- DTO structs that mirror the Discogs API response shape
- Mappers that convert DTOs into domain models (`toDomain()` extensions)
- `DiscogsRemoteDataSource` — the only type that touches the network directly

**Presentation** depends only on Domain use cases. Views are passive; all state lives in `@Observable` ViewModels marked `@MainActor`.

**App** wires everything together through a manual dependency injection tree (`AppContainer → NetworkContainer / RepositoryContainer / UseCaseContainer / FeatureContainer`). No third-party DI framework is used.

---

## Technical Decisions

### `/database/search` for artist albums

The `/artists/{id}/releases` endpoint does not return `genre` information. To support genre-based filtering, the app uses `/database/search` with `artist_id` and `type=master` as query parameters. This endpoint returns the same paginated master releases but includes the `genre`, `style`, and `label` fields needed for the filter UI.

### Swift 6 strict concurrency

The codebase compiles cleanly under Swift 6's strict concurrency model. All ViewModels are `@MainActor`-isolated, which also satisfies the actor-isolation requirements of Swift Testing's `#expect` macro in `@MainActor` test contexts. No `nonisolated` workarounds or `@unchecked Sendable` casts were needed.

### Pagination and debounced search

Search results use a 500 ms debounce: each keystroke cancels the previous `Task` before scheduling a new one, preventing redundant network calls. Pagination is triggered automatically when the last visible row appears on screen (`onAppear` on the trailing sentinel row).

### In-memory filter

Album filtering (by year, genre, and label) is applied entirely in memory on the already-fetched `allAlbums` array. Filter options (available years, genres, labels) are derived from the loaded data, so they always reflect what is actually present in the current result set.

### Dependency injection

All dependencies flow from `AppContainer` at app startup through a tree of smaller containers. Each container is responsible for constructing its own layer's objects using `lazy var`, so instances are only created when first accessed.

---

## Static Analysis — SwiftLint

[SwiftLint](https://github.com/realm/SwiftLint) is integrated as a build phase that runs on every compilation.

SwiftLint runs automatically as a build phase via the `SwiftLintBuildToolPlugin` SPM package — no manual installation required. It will execute on every build inside Xcode.

### Configuration

The `.swiftlint.yml` file at the project root applies the following policy:

| Setting | Value |
|---|---|
| Analyzed paths | `Sources/` only |
| Opt-in rules | `empty_count`, `force_unwrapping` |

Test files are excluded to avoid noise from mock and fixture code, where controlled force-unwraps are acceptable.

Opt-in rules:
- `empty_count` — enforces `.isEmpty` over `== 0` comparisons on collections
- `force_unwrapping` — forbids `!` force-unwraps, encouraging safe optional handling instead

All other default SwiftLint rules (such as `line_length`, `trailing_whitespace`, and `unused_closure_parameter`) remain active.

### Interpreting results

SwiftLint violations appear in two severity levels:

- **Warning** — style issues that do not break functionality (e.g. long lines, trailing whitespace). Reported in the Xcode issue navigator but do not fail the build
- **Error** — violations of the opt-in rules above (force unwraps). These cause a build failure

The current codebase produces zero warnings and zero errors under this configuration.

---

## Development Process

The implementation started from the API contract: I read the Discogs documentation first and mapped out which endpoints were needed and what data each returned. This is where I identified the `genre` gap in the releases endpoint and decided early to use `/database/search` instead.

Architecture was defined before writing any feature code. Having the layer boundaries in place meant that each feature (search, detail, albums) could be built independently with its own ViewModel, use case, and tests, without coupling to the others.

Tests were written alongside the implementation rather than after. Mocking at the `ArtistRepository` protocol boundary kept test setup lightweight — no URL session interception or network stubbing was needed.
