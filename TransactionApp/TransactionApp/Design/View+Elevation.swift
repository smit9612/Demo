import SwiftUI

extension View {
    func elevation(_ level: ElevationLevel) -> some View {
        modifier(ElevationModifier(level: level))
    }
}

private struct ElevationModifier: ViewModifier {
    let level: ElevationLevel

    func body(content: Content) -> some View {
        switch level {
        case .low:
            content.shadow(color: .black.opacity(0.08), radius: 2, x: 0, y: 1)
        case .medium:
            content.shadow(color: .black.opacity(0.12), radius: 4, x: 0, y: 2)
        case .high:
            content.shadow(color: .black.opacity(0.16), radius: 8, x: 0, y: 4)
        }
    }
}
