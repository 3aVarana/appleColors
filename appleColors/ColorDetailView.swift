import SwiftUI

struct ColorDetailView: View {
    let appColor: AppColor
    @Environment(\.dismiss) private var dismiss

    @State private var copiedHex: Bool = false
    @State private var copiedCode: Bool = false
    @State private var copiedRGB: Bool = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    // Large color swatch
                    colorSwatch

                    // Info section
                    infoSection
                        .padding(.top, 28)

                    // Copy buttons
                    copyButtons
                        .padding(.top, 28)
                        .padding(.bottom, 48)
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle(appColor.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                        .fontWeight(.semibold)
                }
            }
        }
    }

    private var colorSwatch: some View {
        ZStack(alignment: .bottomLeading) {
            appColor.color
                .frame(height: 260)
                .overlay(alignment: .topLeading) {
                    LinearGradient(
                        colors: [.white.opacity(0.18), .clear],
                        startPoint: .topLeading,
                        endPoint: .center
                    )
                }

            // Category badge
            Label(appColor.category.rawValue, systemImage: appColor.category.icon)
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundStyle(appColor.textColor.opacity(0.9))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(.ultraThinMaterial, in: Capsule())
                .padding(16)
        }
    }

    private var infoSection: some View {
        VStack(spacing: 0) {
            infoRow(label: "Name", value: appColor.name)
            Divider().padding(.leading, 16)
            infoRow(label: "Hex", value: appColor.hex)
            Divider().padding(.leading, 16)
            infoRow(label: "RGB", value: appColor.rgbString)
            if let swiftUIName = appColor.swiftUIName {
                Divider().padding(.leading, 16)
                infoRow(label: "SwiftUI", value: swiftUIName)
            }
        }
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal, 16)
    }

    private func infoRow(label: String, value: String) -> some View {
        HStack {
            Text(label)
                .font(.system(.subheadline, design: .rounded, weight: .regular))
                .foregroundStyle(.secondary)
                .frame(width: 72, alignment: .leading)
            Text(value)
                .font(.system(.subheadline, design: .monospaced, weight: .medium))
                .foregroundStyle(.primary)
                .textSelection(.enabled)
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private var copyButtons: some View {
        VStack(spacing: 12) {
            copyButton(
                title: copiedHex ? "Copied!" : "Copy Hex Code",
                icon: copiedHex ? "checkmark" : "number",
                isCopied: copiedHex,
                isCopiedBinding: $copiedHex,
                text: appColor.hex
            )
            copyButton(
                title: copiedCode ? "Copied!" : "Copy SwiftUI Code",
                icon: copiedCode ? "checkmark" : "swift",
                isCopied: copiedCode,
                isCopiedBinding: $copiedCode,
                text: appColor.swiftUICode
            )
            copyButton(
                title: copiedRGB ? "Copied!" : "Copy RGB Values",
                icon: copiedRGB ? "checkmark" : "paintbrush.fill",
                isCopied: copiedRGB,
                isCopiedBinding: $copiedRGB,
                text: appColor.rgbString
            )
        }
        .padding(.horizontal, 16)
    }

    private func copyButton(
        title: String,
        icon: String,
        isCopied: Bool,
        isCopiedBinding: Binding<Bool>,
        text: String
    ) -> some View {
        Button {
            UIPasteboard.general.string = text
            UINotificationFeedbackGenerator().notificationOccurred(.success)
            withAnimation(.spring(response: 0.3)) { isCopiedBinding.wrappedValue = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation(.spring(response: 0.3)) { isCopiedBinding.wrappedValue = false }
            }
        } label: {
            Label(title, systemImage: icon)
                .font(.system(.body, design: .rounded, weight: .semibold))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(isCopied ? Color.green : appColor.color, in: RoundedRectangle(cornerRadius: 14))
                .foregroundStyle(isCopied ? .white : appColor.textColor)
                .animation(.spring(response: 0.3), value: isCopied)
        }
    }
}
