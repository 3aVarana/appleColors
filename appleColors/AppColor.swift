import SwiftUI

struct AppColor: Identifiable, Hashable {
    let id: UUID = UUID()
    let name: String
    let red: Double
    let green: Double
    let blue: Double
    let category: ColorCategory
    let swiftUIName: String?

    var color: Color {
        Color(.sRGB, red: red, green: green, blue: blue, opacity: 1)
    }

    var hex: String {
        let r = Int((red * 255).rounded())
        let g = Int((green * 255).rounded())
        let b = Int((blue * 255).rounded())
        return String(format: "#%02X%02X%02X", r, g, b)
    }

    var rgbString: String {
        let r = Int((red * 255).rounded())
        let g = Int((green * 255).rounded())
        let b = Int((blue * 255).rounded())
        return "R \(r)  G \(g)  B \(b)"
    }

    var swiftUICode: String {
        if let name = swiftUIName {
            return name
        }
        return String(format: "Color(.sRGB, red: %.3f, green: %.3f, blue: %.3f)", red, green, blue)
    }

    /// Returns true if the color is light enough to require dark text on top
    var isLight: Bool {
        0.299 * red + 0.587 * green + 0.114 * blue > 0.55
    }

    var textColor: Color {
        isLight ? .black.opacity(0.8) : .white
    }
}
