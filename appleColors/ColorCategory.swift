import SwiftUI

enum ColorCategory: String, CaseIterable, Identifiable {
    case all       = "All"
    case system    = "Swift / Xcode"
    case warm      = "Warm"
    case cold      = "Cold"
    case blueFever = "Blue Fever"
    case neutral   = "Neutral"
    case pastel    = "Pastel"
    case neon      = "Neon"
    case earth     = "Earth Tones"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .all:       return "square.grid.2x2.fill"
        case .system:    return "swift"
        case .warm:      return "sun.max.fill"
        case .cold:      return "snowflake"
        case .blueFever: return "drop.fill"
        case .neutral:   return "circle.lefthalf.filled"
        case .pastel:    return "paintpalette.fill"
        case .neon:      return "bolt.fill"
        case .earth:     return "leaf.fill"
        }
    }

    var accentColor: Color {
        switch self {
        case .all:       return .secondary
        case .system:    return Color(.sRGB, red: 0.98, green: 0.37, blue: 0.01, opacity: 1) // Swift orange
        case .warm:      return .orange
        case .cold:      return .cyan
        case .blueFever: return .blue
        case .neutral:   return .gray
        case .pastel:    return Color(.sRGB, red: 1.0, green: 0.71, blue: 0.76, opacity: 1)
        case .neon:      return Color(.sRGB, red: 0.20, green: 1.0, blue: 0.40, opacity: 1)
        case .earth:     return Color(.sRGB, red: 0.64, green: 0.39, blue: 0.20, opacity: 1)
        }
    }
}
