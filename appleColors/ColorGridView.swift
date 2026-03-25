import SwiftUI

struct ColorGridView: View {
    @Bindable var viewModel: CatalogViewModel
    @Binding var detailColor: AppColor?

    var columns: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 12), count: viewModel.columnCount)
    }

    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(viewModel.filteredColors) { appColor in
                ColorCardView(
                    appColor: appColor,
                    isSelected: viewModel.selectedColor?.id == appColor.id,
                    onTap: { viewModel.select(appColor) },
                    onLongPress: { detailColor = appColor }
                )
                .transition(.scale(scale: 0.85).combined(with: .opacity))
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.75), value: viewModel.columnCount)
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: viewModel.filteredColors.map(\.id))
        .padding(.horizontal, 16)
        .padding(.bottom, 32)
    }
}
