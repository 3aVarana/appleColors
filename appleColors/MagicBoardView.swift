import SwiftUI

struct MagicBoardView: View {
    let selectedColor: AppColor?

    @State private var rotationX: Double = -6
    @State private var rotationY: Double = -12
    @State private var scale: CGFloat = 0.97
    @State private var offsetY: CGFloat = 0
    @State private var showJoke: Bool = false
    @State private var currentJoke: String = ""
    @State private var jokeIndex: Int = 0
    @State private var glowPulse: Double = 0.4

    private let jokes: [String] = [
        "Feeling blue? Me too.",
        "Life is rosy if you let it.",
        "Orange you glad I'm here?",
        "Don't be grey about everything.",
        "Keep it colorful!",
        "True colors always shine.",
        "Paint the town red!",
        "In the pink of health.",
        "Green with envy? Same.",
        "Golden hour hits different.",
        "Caught red-handed.",
        "Every hue tells a story.",
        "Seeing red? Take a breath.",
        "The world in technicolor.",
        "Violet you in my heart.",
        "Pretty in any hue.",
        "Teal me something beautiful.",
    ]

    var displayColor: Color {
        selectedColor?.color ?? Color(.sRGB, red: 0.0, green: 0.478, blue: 1.0, opacity: 1)
    }

    var body: some View {
        ZStack {
            // Glow behind board
            RoundedRectangle(cornerRadius: 28)
                .fill(displayColor)
                .blur(radius: 30)
                .opacity(glowPulse)
                .padding(12)

            // Board card
            RoundedRectangle(cornerRadius: 24)
                .fill(displayColor)
                .overlay(alignment: .topLeading) {
                    // Shine overlay
                    LinearGradient(
                        colors: [.white.opacity(0.25), .clear],
                        startPoint: .topLeading,
                        endPoint: .center
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                }
                .overlay {
                    boardContent
                }
                .shadow(color: displayColor.opacity(0.55), radius: 18, x: 0, y: 8)
        }
        .frame(height: 210)
        .padding(.horizontal, 20)
        .scaleEffect(scale)
        .offset(y: offsetY)
        .rotation3DEffect(.degrees(rotationX), axis: (x: 1, y: 0, z: 0), perspective: 0.6)
        .rotation3DEffect(.degrees(rotationY), axis: (x: 0, y: 1, z: 0), perspective: 0.6)
        .onAppear {
            startAnimations()
            scheduleJokes()
        }
    }

    private var boardContent: some View {
        VStack(spacing: 6) {
            if let color = selectedColor {
                Text(color.name)
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundStyle(color.textColor)
                    .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
                    .transition(.asymmetric(
                        insertion: .scale(scale: 0.7).combined(with: .opacity),
                        removal: .opacity
                    ))

                Text(color.hex)
                    .font(.system(size: 14, weight: .medium, design: .monospaced))
                    .foregroundStyle(color.textColor.opacity(0.75))
                    .transition(.opacity)
            } else {
                Text("Tap a color")
                    .font(.system(size: 22, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white.opacity(0.7))
            }

            if showJoke {
                Text(currentJoke)
                    .font(.system(size: 13, weight: .regular, design: .rounded).italic())
                    .foregroundStyle((selectedColor?.textColor ?? .white).opacity(0.85))
                    .padding(.top, 4)
                    .transition(.asymmetric(
                        insertion: .move(edge: .bottom).combined(with: .opacity),
                        removal: .opacity
                    ))
            }
        }
        .padding()
        .multilineTextAlignment(.center)
        .animation(.spring(response: 0.45, dampingFraction: 0.7), value: selectedColor?.id)
        .animation(.easeInOut(duration: 0.4), value: showJoke)
    }

    private func startAnimations() {
        // 3D tilt — X axis
        withAnimation(.easeInOut(duration: 5).repeatForever(autoreverses: true)) {
            rotationX = 6
        }
        // 3D tilt — Y axis (offset phase)
        withAnimation(.easeInOut(duration: 7).repeatForever(autoreverses: true)) {
            rotationY = 12
        }
        // Breathing scale
        withAnimation(.easeInOut(duration: 3.5).repeatForever(autoreverses: true)) {
            scale = 1.04
        }
        // Float up/down
        withAnimation(.easeInOut(duration: 4).repeatForever(autoreverses: true)) {
            offsetY = -10
        }
        // Glow pulse
        withAnimation(.easeInOut(duration: 2.5).repeatForever(autoreverses: true)) {
            glowPulse = 0.65
        }
    }

    private func scheduleJokes() {
        // Show first joke after a short delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            showNextJoke()
        }
    }

    private func showNextJoke() {
        currentJoke = jokes[jokeIndex % jokes.count]
        jokeIndex += 1
        withAnimation { showJoke = true }

        DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) {
            withAnimation { showJoke = false }
            // Schedule next joke
            DispatchQueue.main.asyncAfter(deadline: .now() + 8) {
                showNextJoke()
            }
        }
    }
}
