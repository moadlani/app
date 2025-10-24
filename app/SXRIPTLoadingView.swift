import SwiftUI

struct SXRIPTLoadingView: View {
    var onFinished: (() -> Void)?

    private let letters: [Character] = Array("SXRIPT")
    @State private var revealedCount: Int = 0
    @State private var finished = false

    private let stepDelay: Double = 0.12
    private let baseAnim  = Animation.spring(response: 0.5, dampingFraction: 0.8)

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            HStack(spacing: 8) {
                ForEach(letters.indices, id: \.self) { i in
                    let isVisible = i < revealedCount

                    Text(String(letters[i]))
                        .font(.system(size: 48, weight: .semibold, design: .rounded))
                        .kerning(1.5)
                        .foregroundStyle(.white)
                        .opacity(isVisible ? 1 : 0)
                        .offset(y: isVisible ? 0 : 12)
                        .blur(radius: isVisible ? 0 : 6)
                        .animation(baseAnim.delay(Double(i) * stepDelay), value: revealedCount)
                }
            }
            .accessibilityLabel("SXRIPT")

            if finished {
                SheenOverlay()
                    .allowsHitTesting(false)
                    .transition(.opacity)
            }
        }
        .task {
            // Apparition séquentielle des lettres
            for i in 0..<letters.count {
                try? await Task.sleep(nanoseconds: UInt64(stepDelay * 1_000_000_000))
                withAnimation { revealedCount = i + 1 }
            }
            // Petite pause + brillance
            try? await Task.sleep(nanoseconds: 400_000_000)
            withAnimation(.easeInOut(duration: 0.6)) { finished = true }

            // Laisse l’effet visible un court instant puis signale la fin
            try? await Task.sleep(nanoseconds: 500_000_000)
            await MainActor.run { onFinished?() }
        }
    }
}

private struct SheenOverlay: View {
    @State private var x: CGFloat = -1
    var body: some View {
        LinearGradient(
            gradient: Gradient(colors: [.clear, .white.opacity(0.35), .clear]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .blendMode(.screen)
        .mask(Rectangle().fill(.white))
        .opacity(0.9)
        .rotationEffect(.degrees(8))
        .offset(x: UIScreen.main.bounds.width * x)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.4).repeatForever(autoreverses: false)) {
                x = 1.6
            }
        }
    }
}

