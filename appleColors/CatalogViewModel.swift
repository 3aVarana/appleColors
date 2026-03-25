import SwiftUI
import Observation

@Observable
final class CatalogViewModel {
    var selectedColor: AppColor? = nil
    var selectedCategory: ColorCategory = .all
    var columnCount: Int = 2
    var searchText: String = ""

    var filteredColors: [AppColor] {
        var colors = ColorCatalog.all

        if selectedCategory != .all {
            colors = colors.filter { $0.category == selectedCategory }
        }

        if !searchText.isEmpty {
            colors = colors.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }

        return colors
    }

    func select(_ color: AppColor) {
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
            selectedColor = color
        }
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
    }

    var boardColor: Color {
        selectedColor?.color ?? Color.blue
    }
}
