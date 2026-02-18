import SwiftUI

// MARK: - Environment

private struct ColorblindModeKey: EnvironmentKey {

    static let defaultValue = false
}

extension EnvironmentValues {

    var colorblindMode: Bool {

        get { self[ColorblindModeKey.self] }
        set { self[ColorblindModeKey.self] = newValue }
    }
}

// MARK: - Adaptive Accent Modifier

struct AdaptiveAccentModifier: ViewModifier {

    @Environment(\.colorblindMode) var colorblindMode

    func body(content: Content) -> some View {

        content.tint(colorblindMode ? Color.primary : Color.blue)
    }
}

extension View {

    func adaptiveAccent() -> some View {

        modifier(AdaptiveAccentModifier())
    }
}
