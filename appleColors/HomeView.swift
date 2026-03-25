import SwiftUI

struct HomeView: View {
    @State private var viewModel = CatalogViewModel()
    @State private var detailColor: AppColor? = nil

    var body: some View {
        NavigationStack {
            ScrollView {
                ColorGridView(viewModel: viewModel, detailColor: $detailColor)
            }
            .scrollIndicators(.hidden)
            // Board + category filter pinned above the scroll view
            .safeAreaInset(edge: .top, spacing: 0) {
                pinnedHeader
            }
            // Reactive background gradient
            .background(
                LinearGradient(
                    colors: [viewModel.boardColor.opacity(0.18), Color(.systemBackground)],
                    startPoint: .top,
                    endPoint: .center
                )
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.6), value: viewModel.selectedColor?.id)
            )
            .navigationTitle("Apple Colors")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { toolbarItems }
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .automatic),
                prompt: "Search colors…"
            )
        }
        .sheet(item: $detailColor) { color in
            ColorDetailView(appColor: color)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }

    // MARK: - Pinned Header (board + category filter)

    private var pinnedHeader: some View {
        VStack(spacing: 0) {
            MagicBoardView(selectedColor: viewModel.selectedColor)
                .padding(.top, 8)
                .padding(.bottom, 12)

            categoryFilter
                .padding(.bottom, 10)
        }
        .background(.bar)
    }

    // MARK: - Category Filter

    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(ColorCategory.allCases) { category in
                    categoryChip(category)
                }
            }
            .padding(.horizontal, 16)
        }
    }

    private func categoryChip(_ category: ColorCategory) -> some View {
        let isSelected = viewModel.selectedCategory == category
        return Button {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                viewModel.selectedCategory = category
            }
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        } label: {
            HStack(spacing: 5) {
                Image(systemName: category.icon)
                    .font(.system(size: 11, weight: .semibold))
                Text(category.rawValue)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background {
                if isSelected {
                    Capsule().fill(category.accentColor)
                } else {
                    Capsule().fill(Color(.secondarySystemBackground))
                }
            }
            .foregroundStyle(isSelected ? .white : .secondary)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
        }
        .buttonStyle(.plain)
    }

    // MARK: - Toolbar

    @ToolbarContentBuilder
    private var toolbarItems: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            HStack(spacing: 4) {
                ForEach([1, 2, 3], id: \.self) { count in
                    Button {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                            viewModel.columnCount = count
                        }
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    } label: {
                        Image(systemName: columnIcon(for: count))
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(viewModel.columnCount == count ? .primary : .secondary)
                            .frame(width: 30, height: 30)
                            .background {
                                if viewModel.columnCount == count {
                                    RoundedRectangle(cornerRadius: 7)
                                        .fill(Color(.tertiarySystemBackground))
                                }
                            }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func columnIcon(for count: Int) -> String {
        switch count {
        case 1: return "rectangle.grid.1x2"
        case 2: return "rectangle.grid.2x2"
        default: return "rectangle.grid.3x2"
        }
    }
}
