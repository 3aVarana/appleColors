# Apple Color Catalog — Implementation Plan

---

## Target Platform
- iOS 26+
- SwiftUI only, no UIKit
- Minimum deployment: iOS 26.0

---

## App Architecture

### Structure
```
appleColors/
├── Models/
│   ├── AppColor.swift         — color model (name, rgb, hex, category, swiftUIName?)
│   └── ColorCategory.swift    — category enum
├── Data/
│   └── ColorCatalog.swift     — 300 hardcoded colors
├── Views/
│   ├── HomeView.swift         — main screen
│   ├── MagicBoardView.swift   — animated 3D hero board
│   ├── ColorGridView.swift    — grid with column toggle
│   ├── ColorCardView.swift    — individual color card
│   └── ColorDetailView.swift  — full-screen detail sheet
├── ViewModels/
│   └── CatalogViewModel.swift — selected color, filter, column count, search
└── appleColorsApp.swift
```

---

## Data Model

### AppColor
```swift
struct AppColor: Identifiable {
    let id: UUID
    let name: String
    let red: Double      // 0–1
    let green: Double
    let blue: Double
    let hex: String      // e.g. "#FF6B6B"
    let category: ColorCategory
    let swiftUIName: String?   // e.g. "Color.indigo" — nil if not a system color
}
```

### ColorCategory
```swift
enum ColorCategory: String, CaseIterable {
    case system    = "Swift / Xcode"
    case warm      = "Warm"
    case cold      = "Cold"
    case blueFever = "Blue Fever"
    case neutral   = "Neutral"
    case pastel    = "Pastel"
    case neon      = "Neon"
    case earth     = "Earth Tones"
}
```

> Categories beyond your original list: Pastel, Neon, Earth Tones — these help reach 300 colors with meaningful groupings.

---

## Color Data (300 colors)

| Category       | Count |
|----------------|-------|
| Swift / Xcode  | ~30   |
| Warm           | ~50   |
| Cold           | ~50   |
| Blue Fever     | ~40   |
| Neutral        | ~30   |
| Pastel         | ~40   |
| Neon           | ~30   |
| Earth Tones    | ~30   |

- Swift/Xcode colors include: `.red`, `.orange`, `.yellow`, `.green`, `.mint`, `.teal`, `.cyan`, `.blue`, `.indigo`, `.purple`, `.pink`, `.brown`, `.gray`, `.black`, `.white` and their system variants (e.g. `systemBlue`, `systemTeal`, etc.)
- All others are curated RGB values with descriptive names (e.g. "Coral Sunset", "Arctic Mist")

---

## Screens & Views

### 1. HomeView
- Two-section layout using a `ScrollView` + sticky-style top area
- Top: `MagicBoardView` — reacts to selected color
- Bottom: `ColorGridView` — scrollable grid of cards
- Search bar (`.searchable`) filters cards by name
- Column toggle button (1 / 2 / 3) in the toolbar

### 2. MagicBoardView (Hero)
Animations running continuously:
- **3D rotation** — slow Y-axis rotation using `rotation3DEffect` + `withAnimation(.linear(duration: 6).repeatForever)`
- **Breathing scale** — subtle scale up/down `scaleEffect` oscillation
- **Float movement** — gentle vertical offset using `offset(y:)` + sine wave animation
- **Color transition** — when a card is tapped, board animates to new color with `.animation(.spring)`
- **Joke text** — appears every ~8 seconds, fades in/out with a color-themed pun
  - Examples: "Feeling blue?", "Life is rosy.", "Don't be so grey about it."
- Background: frosted glass card (`.ultraThinMaterial`) with a large rounded rect filled with selected color

### 3. ColorGridView
- `LazyVGrid` with dynamic columns (1–3)
- Animated column change using `withAnimation(.spring)`
- Each cell is a `ColorCardView`

### 4. ColorCardView
- Rounded rectangle filled with the color
- Color name in small text below (white or black, auto-contrast)
- Hex code in even smaller text (answers the open question — shown on card)
- Tap → updates selected color in ViewModel + triggers haptic feedback
- Press animation: slight scale-down on tap with spring bounce back
- SwiftUI name badge (small pill) if the color has one

### 5. ColorDetailView (sheet)
Presented as a `.sheet` when user long-presses a card:
- Full color display at top (large rounded rect)
- Color name (large title)
- RGB values
- Hex code
- SwiftUI name (if applicable)
- "Copy Hex" button
- "Copy SwiftUI Code" button — copies e.g. `Color(.sRGB, red: 0.5, green: 0.2, blue: 0.8)`
- Haptic on copy
- Dismiss with swipe down

---

## Animations Summary

| Element            | Animation                                      |
|--------------------|------------------------------------------------|
| Board rotation     | Continuous linear 3D Y rotation (6s loop)     |
| Board scale        | Breathing scale 0.95–1.0 (3s loop)            |
| Board float        | Vertical offset ±8pt (4s loop)                |
| Color change       | Spring animation on color fill                 |
| Joke text          | Fade in/out every 8s                           |
| Grid column change | Spring layout animation                        |
| Card tap           | Scale down + spring bounce                     |
| Sheet presentation | Default SwiftUI sheet with spring              |
| Category filter    | Slide + fade transition on grid update         |

---

## UI Style

- Background: dark or system adaptive
- Cards: rounded corners (16pt), subtle shadow
- Board: large rounded rect (24pt radius), drop shadow, material background
- Typography: SF Rounded where possible for a friendly feel
- Haptics: `UIImpactFeedbackGenerator` on card tap, `UINotificationFeedbackGenerator` on copy

---

## Build Order

1. `AppColor` model + `ColorCategory` enum
2. `ColorCatalog` — all 300 colors hardcoded
3. `CatalogViewModel` — selected color, search, column count, category filter
4. `ColorCardView`
5. `ColorGridView` with column toggle
6. `MagicBoardView` with all animations
7. `HomeView` composing board + grid + search
8. `ColorDetailView` sheet with copy buttons
9. Polish — transitions, haptics, shadows, final UI pass

---

## Open Questions (your call before we start)

1. **iOS target** — iOS 18 (`.ultraThinMaterial`) or iOS 26 (Liquid Glass)?
2. **Category filter** — should there be a filter bar to show only one category at a time, or always show all colors with category labels as section headers?
3. **Board initial state** — random color on launch or a fixed default (e.g. Apple blue)?
4. **Jokes** — color-themed puns or any random jokes?
5. **Detail view trigger** — long press (my suggestion) or a dedicated info button on each card?
