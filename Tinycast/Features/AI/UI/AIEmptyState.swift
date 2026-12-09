import SwiftUI

/// What an empty chat shows on either surface, and why it cannot answer when it cannot.
struct AIEmptyState: View {

    @Environment(\.metrics) private var metrics
    let message: String?
    let canConfigure: Bool
    let onConfigure: () -> Void

    var body: some View {
        VStack(spacing: metrics.spacing.md) {
            Image(systemName: "sparkles")
                .font(.largeTitle)
                .symbolRenderingMode(.hierarchical)
                .foregroundStyle(.tertiary)
                .accessibilityLabel(Text("Ask anything"))
            if let message {
                Text(message)
                    .font(metrics.typography.rowTrailing)
                    .foregroundStyle(Theme.Colors.textTertiary)
                    .multilineTextAlignment(.center)
                if canConfigure { Button("Configure AI", action: onConfigure) }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, metrics.spacing.xxl)
    }
}

struct ChatThinkingIndicator: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 30, paused: reduceMotion || !Motion.isEnabled)) { tick in
            HStack(spacing: Theme.Spacing.xxs) {
                ForEach(0..<3) { index in
                    let phase = tick.date.timeIntervalSinceReferenceDate * 5 - Double(index)
                    let pulse = reduceMotion || !Motion.isEnabled ? 0.5 : (1 + sin(phase)) / 2
                    Circle()
                        .frame(width: Theme.Spacing.xs, height: Theme.Spacing.xs)
                        .opacity(0.35 + pulse * 0.65)
                        .offset(y: -pulse * Theme.Spacing.xxs)
                }
            }
        }
        .foregroundStyle(Theme.Colors.textSecondary)
        .accessibilityLabel(Text("Working…"))
    }
}
