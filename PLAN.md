# DevCard — Implementation Plan

A step-by-step guide to building DevCard, organized into checkpoints.

---

## Checkpoint 1: Foundation & Models
**Goal:** Set up the project and define your data models

### Tasks
- [ ] Create Xcode project and add folder structure
- [ ] `Models/Remote/GitHubUserResponse.swift` — DTO for user API response
- [ ] `Models/Remote/GitHubRepoResponse.swift` — DTO for repos API response
- [ ] `Models/Local/DeveloperProfile.swift` — Domain model with computed properties
- [ ] `Models/Local/CardStyle.swift` — Enum for card visual styles
- [ ] `Models/Mappers/DeveloperProfileMapper.swift` — Convert DTOs to domain model
- [ ] `Utils/Constants.swift` — API keys, base URLs, magic numbers

### Concepts Practiced
- `Codable` with custom coding keys
- Optional properties
- Computed properties
- Date formatting (ISO8601)
- Enum with raw values

---

## Checkpoint 2: Networking Layer
**Goal:** Build a reusable, generic HTTP client

### Tasks
- [ ] `Services/Network/HTTPMethod.swift` — Enum for GET/POST/etc
- [ ] `Services/Network/NetworkError.swift` — Custom error enum with associated values
- [ ] `Services/Network/Endpoint.swift` — Protocol for defining API endpoints
- [ ] `Services/Network/GitHubEndpoint.swift` — GitHub-specific endpoints
- [ ] `Services/Network/HTTPClient.swift` — Generic URLSession wrapper
- [ ] `Services/Protocols/GitHubServicing.swift` — Protocol for GitHub API
- [ ] `Services/Network/GitHubService.swift` — Concrete implementation

### Concepts Practiced
- `async/await`
- `throws` and error handling
- Generics (`<T: Codable>`)
- Protocol-oriented design
- Dependency injection

---

## Checkpoint 3: Search Feature (SwiftUI)
**Goal:** Search for GitHub users and display results

### Tasks
- [ ] `ViewModels/SearchViewModel.swift` — State, loading, error handling
- [ ] `Views/SwiftUI/Search/SearchView.swift` — Main search screen
- [ ] `Views/SwiftUI/Search/SearchBar.swift` — Reusable search input
- [ ] `Views/SwiftUI/Search/SearchResultCard.swift` — Display user card
- [ ] `Views/SwiftUI/Components/LoadingView.swift` — Loading indicator
- [ ] `Views/SwiftUI/Components/EmptyStateView.swift` — Empty/error states
- [ ] `Views/SwiftUI/Components/ErrorView.swift` — Error with retry
- [ ] `App/DevCardApp.swift` — App entry point with NavigationStack

### Concepts Practiced
- `@Observable` or `ObservableObject + @Published`
- `@State` and `@StateObject`
- `@MainActor`
- `Task` for async work
- `switch` on enum state
- `@ViewBuilder`

---

## Checkpoint 4: Reusable Components
**Goal:** Build polished, reusable UI components

### Tasks
- [ ] `Views/SwiftUI/Components/StatView.swift` — Icon + value + label
- [ ] `Views/SwiftUI/Components/ScoreBar.swift` — Progress bar with label
- [ ] `Views/SwiftUI/Components/AsyncCachedImage.swift` — Image loader with cache
- [ ] `Views/SwiftUI/Modifiers/CardStyleModifier.swift` — Card styling modifier
- [ ] `Views/SwiftUI/Modifiers/ShimmerModifier.swift` — Loading shimmer effect
- [ ] `Extensions/View+Extensions.swift` — Convenience view extensions
- [ ] `Extensions/Color+Theme.swift` — App color palette

### Concepts Practiced
- Custom `ViewModifier`
- `GeometryReader` for sizing
- View composition
- Extensions
- SF Symbols

---

## Checkpoint 5: Persistence Layer
**Goal:** Save and load the developer collection

### Tasks
- [ ] `Services/Protocols/CollectionStoring.swift` — Storage protocol
- [ ] `Services/Persistence/CollectionStorage.swift` — FileManager JSON storage
- [ ] `Services/Persistence/SettingsStore.swift` — UserDefaults wrapper
- [ ] `Services/Persistence/SwiftDataContainer.swift` — SwiftData setup (optional)

### Concepts Practiced
- `FileManager` for file I/O
- `JSONEncoder` / `JSONDecoder`
- `UserDefaults`
- Error handling with `throws`
- Singleton pattern (shared instance)
- SwiftData `@Model` (optional)

---

## Checkpoint 6: Collection Feature
**Goal:** View and manage saved developers

### Tasks
- [ ] `ViewModels/CollectionViewModel.swift` — Manage collection state
- [ ] `Views/SwiftUI/Collection/CollectionView.swift` — List of saved cards
- [ ] `Views/SwiftUI/Collection/DeveloperRow.swift` — List row component
- [ ] `Views/SwiftUI/Collection/SortPickerView.swift` — Sort options sheet
- [ ] Integrate "Add to Collection" in SearchResultCard
- [ ] Add swipe-to-delete in CollectionView

### Concepts Practiced
- `@Binding` for passing editable state
- `sheet` presentation
- `List` with swipe actions
- Sorting and filtering
- `@Environment(\.dismiss)`

---

## Checkpoint 7: UIKit Card Renderer
**Goal:** Build a pixel-perfect card view in UIKit

### Tasks
- [ ] `Views/UIKit/CardRenderer/CardView.swift` — Custom UIView subclass
- [ ] `Views/UIKit/CardRenderer/CardPreviewViewController.swift` — UIViewController
- [ ] `Views/UIKit/CardRenderer/CardExporter.swift` — Render card to UIImage
- [ ] `Views/UIKit/Components/StatBarView.swift` — UIKit progress bar
- [ ] `Views/UIKit/Components/AvatarView.swift` — Circular image view
- [ ] Add Auto Layout constraints programmatically

### Concepts Practiced
- `UIViewController` without storyboards
- `UIView` subclassing
- `NSLayoutConstraint` with anchors
- `UIStackView` for layout
- `UIGraphicsImageRenderer` for export

---

## Checkpoint 8: Gestures & Interactions
**Goal:** Add interactive gestures to cards

### Tasks
- [ ] Add tap gesture to flip card (front/back)
- [ ] Add swipe-up gesture to share
- [ ] Add long-press gesture for context menu
- [ ] Implement card flip animation (UIView.transition)
- [ ] Add haptic feedback on interactions

### Concepts Practiced
- `UITapGestureRecognizer`
- `UISwipeGestureRecognizer`
- `UILongPressGestureRecognizer`
- `UIView.animate` and transitions
- `UIImpactFeedbackGenerator`

---

## Checkpoint 9: Image Caching
**Goal:** Efficiently load and cache avatar images

### Tasks
- [ ] `Services/Protocols/ImageLoading.swift` — Image loader protocol
- [ ] `Services/ImageCache/ImageLoader.swift` — Async image loading + NSCache
- [ ] Integrate ImageLoader into AsyncCachedImage
- [ ] Handle loading/error states for images

### Concepts Practiced
- `NSCache` for in-memory caching
- `async/await` image loading
- `@MainActor` for UI updates
- Cancellation support

---

## Checkpoint 10: Navigation & Detail View
**Goal:** Navigate to detailed card view

### Tasks
- [ ] `ViewModels/CardDetailViewModel.swift` — Detail state
- [ ] `Views/SwiftUI/Detail/CardDetailView.swift` — Full card detail
- [ ] Add NavigationLink from SearchResultCard
- [ ] Add NavigationLink from DeveloperRow
- [ ] Pass data between views via initializers
- [ ] Add "Share Card" button with UIActivityViewController

### Concepts Practiced
- `NavigationLink` and `navigationDestination`
- Data passing via initializers
- `ShareLink` or `UIActivityViewController`
- Deep linking concepts

---

## Checkpoint 11: Settings & Polish
**Goal:** Add settings and final polish

### Tasks
- [ ] `ViewModels/SettingsViewModel.swift` — Settings state
- [ ] `Views/SwiftUI/Settings/SettingsView.swift` — Settings screen
- [ ] Add dark/light mode toggle (follow system or override)
- [ ] Add card style preference
- [ ] Add onboarding screen (first launch)
- [ ] Add app icon and launch screen
- [ ] Review all error states and edge cases

### Concepts Practiced
- `UserDefaults` for preferences
- `@AppStorage` property wrapper
- Conditional UI based on settings
- `sheet(isPresented:)` for onboarding

---

## Checkpoint 12: Testing (Optional but Recommended)
**Goal:** Write unit tests for critical paths

### Tasks
- [ ] `Tests/ServiceTests/MockGitHubService.swift` — Mock for testing
- [ ] `Tests/ViewModelTests/SearchViewModelTests.swift` — Test search flow
- [ ] `Tests/ViewModelTests/CollectionViewModelTests.swift` — Test collection
- [ ] `Tests/ServiceTests/CollectionStorageTests.swift` — Test persistence
- [ ] Ensure all tests pass

### Concepts Practiced
- `XCTestCase`
- Mocking with protocols
- `XCTAssertEqual`, `XCTAssertTrue`, `XCTAssertNil`
- Async testing with expectations

---

## Bonus Checkpoint: Stretch Goals
**Goal:** Add advanced features

### Tasks
- [ ] Compare view — side-by-side developer comparison
- [ ] Widgets — show favorite developer on home screen
- [ ] Push notifications — daily developer spotlight
- [ ] iCloud sync — CloudKit integration
- [ ] iPad support — adaptive layouts
- [ ] Localizable strings — support multiple languages

---

## Progress Tracker

| Checkpoint | Status |
|------------|--------|
| 1. Foundation & Models | ⬜ Not started |
| 2. Networking Layer | ⬜ Not started |
| 3. Search Feature | ⬜ Not started |
| 4. Reusable Components | ⬜ Not started |
| 5. Persistence Layer | ⬜ Not started |
| 6. Collection Feature | ⬜ Not started |
| 7. UIKit Card Renderer | ⬜ Not started |
| 8. Gestures & Interactions | ⬜ Not started |
| 9. Image Caching | ⬜ Not started |
| 10. Navigation & Detail | ⬜ Not started |
| 11. Settings & Polish | ⬜ Not started |
| 12. Testing | ⬜ Not started |

---

## How to Use This Plan

1. **Complete checkpoints in order** — each builds on the previous
2. **Check off tasks** as you complete them
3. **Test as you go** — run the app after each checkpoint
4. **Refer to README.md** for concepts you're learning
5. **Don't skip testing** — write tests for at least ViewModels

Good luck! 🚀
