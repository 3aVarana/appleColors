import SwiftUI

struct ColorCardView: View {
    let appColor: AppColor
    let isSelected: Bool
    let onTap: () -> Void
    let onLongPress: () -> Void

    @State private var isPressed: Bool = false

    var body: some View {
        ZStack(alignment: .bottom) {
            // Color fill
            RoundedRectangle(cornerRadius: 16)
                .fill(appColor.color)
                .aspectRatio(1, contentMode: .fit)

            // Bottom label overlay
            VStack(spacing: 2) {
                Text(appColor.name)
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                Text(appColor.hex)
                    .font(.system(size: 9, weight: .regular, design: .monospaced))
                    .opacity(0.85)
            }
            .foregroundStyle(appColor.textColor)
            .padding(.horizontal, 6)
            .padding(.vertical, 5)
            .frame(maxWidth: .infinity)
            .background {
                RoundedRectangle(cornerRadius: 12)
                    .fill(appColor.isLight ? .black.opacity(0.08) : .white.opacity(0.12))
            }
            .padding(4)
        }
        .overlay {
            if isSelected {
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.white, lineWidth: 2.5)
                    .shadow(color: .white.opacity(0.6), radius: 6)
            }
        }
        .shadow(color: appColor.color.opacity(0.4), radius: isSelected ? 12 : 5, x: 0, y: 3)
        .scaleEffect(isPressed ? 0.93 : (isSelected ? 1.04 : 1.0))
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isSelected)
        .animation(.spring(response: 0.2, dampingFraction: 0.7), value: isPressed)
        .onTapGesture {
            onTap()
        }
        .onLongPressGesture(minimumDuration: 0.4, pressing: { pressing in
            withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                isPressed = pressing
            }
        }, perform: {
            UIImpactFeedbackGenerator(style: .rigid).impactOccurred()
            onLongPress()
        })
    }
}
