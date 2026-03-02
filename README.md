# DevCard — GitHub Developer Trading Cards

Search GitHub users, generate collectible trading cards with their stats, and build your collection.

---

## What You'll Learn

### Swift Language Basics
- [ ] Variables, constants, and type inference
- [ ] Optionals — safe unwrapping, nil coalescing, guard let
- [ ] Closures — trailing closure syntax, capture lists
- [ ] Enums with associated values — model API states, results
- [ ] Generics — reusable data structures and services
- [ ] Protocols and protocol extensions

### Swift Concurrency
- [ ] async/await — fetch data from GitHub API
- [ ] Task — create async contexts
- [ ] @MainActor — ensure UI updates on main thread
- [ ] Parallel execution with `async let`
- [ ] Error handling with try/catch and custom error types
- [ ] Task cancellation and handling

### Data & State Management
- [ ] Codable — encode/decode JSON with custom strategies
- [ ] @Observable (iOS 17+) or ObservableObject + @Published
- [ ] @State — local view state
- [ ] @Binding — pass editable state to children
- [ ] @StateObject vs @ObservedObject — ownership semantics
- [ ] @Environment — dependency injection via environment

### SwiftUI Fundamentals
- [ ] List and ForEach with dynamic data
- [ ] NavigationStack with navigationDestination
- [ ] @ViewBuilder and custom view compositions
- [ ] Custom ViewModifier — reusable styling
- [ ] GeometryReader — responsive layouts
- [ ] PreferenceKey — bubble data from child to parent
- [ ] Sheet, popover, and fullScreenCover presentations
- [ ] SwiftUI animations and transitions

### UIKit Fundamentals
- [ ] UIViewController without storyboards
- [ ] Programmatic UI with Auto Layout (NSLayoutConstraint)
- [ ] UITableView with custom cells
- [ ] Delegate and DataSource patterns
- [ ] UIGestureRecognizer — tap, swipe, long press
- [ ] UIKit animations with UIView.animate
- [ ] Bridging UIKit views into SwiftUI (UIViewRepresentable)

### Navigation & Architecture
- [ ] MVVM pattern — separation of concerns
- [ ] Passing data forward with initializers
- [ ] Passing data backward with closures and bindings
- [ ] Coordinator pattern (optional)
- [ ] Dependency injection via protocols
- [ ] Single source of truth for state

### Persistence
- [ ] UserDefaults — simple key-value storage
- [ ] FileManager — read/write JSON files
- [ ] SwiftData (iOS 17+) or CoreData — relational persistence
- [ ] Handling file errors gracefully

### Networking
- [ ] URLSession for HTTP requests
- [ ] Generic HTTP client pattern
- [ ] Endpoint abstraction
- [ ] Request/Response models (DTOs)
- [ ] API error handling
- [ ] Image loading and caching

### Testing & Quality
- [ ] XCTestCase for unit tests
- [ ] Mocking services with protocols
- [ ] Testing ViewModels in isolation
- [ ] XCTAssert functions

### Best Practices
- [ ] Protocol-oriented programming
- [ ] Separating DTOs from domain models
- [ ] Dependency injection
- [ ] Single responsibility principle
- [ ] MARK: comments for organization
- [ ] Access control (private, fileprivate, internal, public)

---

## Project Structure

```
DevCard/
├── App/                    # App lifecycle, entry point
├── Models/
│   ├── Remote/             # API response DTOs
│   ├── Local/              # Domain models
│   └── Mappers/            # Convert Remote → Local
├── Services/
│   ├── Protocols/          # Service interfaces
│   ├── Network/            # API client, endpoints
│   ├── Persistence/        # Storage implementations
│   └── ImageCache/         # Image loading + caching
├── ViewModels/             # State management, business logic
├── Views/
│   ├── SwiftUI/            # SwiftUI views by feature
│   ├── UIKit/              # UIKit views and view controllers
│   └── Shared/             # Helpers for both
├── Extensions/             # Swift/SDK extensions
├── Utils/                  # Constants, helpers
├── Resources/              # Assets, localization
└── Tests/                  # Unit tests
```

---

## Resources

- [GitHub REST API](https://docs.github.com/en/rest)
- [Swift Documentation](https://swift.org/documentation/)
- [SwiftUI Tutorials](https://developer.apple.com/tutorials/swiftui)
- [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)

---

## Author

Learning iOS development, one card at a time.
