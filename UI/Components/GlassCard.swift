import SwiftUI

struct GlassCard<Content: View>: View {
    
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        
        content
            .padding(18)
            .background(OrbitTheme.card)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: OrbitTheme.radius,
                    style: .continuous
                )
            )
            .shadow(
                color: .black.opacity(0.05),
                radius: 6,
                y: 3
            )
    }
}

