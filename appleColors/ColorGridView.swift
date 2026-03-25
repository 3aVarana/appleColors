import SwiftUI

struct ColorGridView: View {
    @Bindable var viewModel: CatalogViewModel
    @Binding var detailColor: AppColor?

    var columns: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 12), count: viewModel.columnCount)
    }

    var body: some View {
        // Wrapping in a container with .id forces a full SwiftUI re-render
        // when the category changes, triggering card insertion/removal transitions.
        Group {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(Array(viewModel.filteredColors.enumerated()), id: \.element.id) { index, appColor in
                    ColorCardView(
                        appColor: appColor,
                        isSelected: viewModel.selectedColor?.id == appColor.id,
                        onTap: { viewModel.select(appColor) },
                        onLongPress: { detailColor = appColor }
                    )
                    // Circle-reveal transition: each card grows from a dot at its center
                    .transition(
                        .asymmetric(
                            insertion: .scale(scale: 0.01, anchor: .center).combined(with: .opacity),
                            removal:   .scale(scale: 0.01, anchor: .center).combined(with: .opacity)
                        )
                    )
                    // Staggered spring per card — first 24 cards get a ripple delay
                    .animation(
                        .spring(response: 0.45, dampingFraction: 0.72)
                        .delay(Double(min(index, 24)) * 0.025),
                        value: viewModel.selectedCategory
                    )
                }
            }
            .animation(.spring(response: 0.4, dampingFraction: 0.75), value: viewModel.columnCount)
        }
        .id(viewModel.selectedCategory)
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .padding(.bottom, 32)
    }
}
