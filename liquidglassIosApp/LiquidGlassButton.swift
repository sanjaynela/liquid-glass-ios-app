import SwiftUI

struct LiquidGlassButton: View {
    @State private var pressed = false
    
    // This view creates a button with liquid-like physics and visual effects
    var body: some View {
        Text("Tap Me")
            .font(.headline)
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                ZStack {
                    // Glass background using our helper
                    BlurView(style: .systemUltraThinMaterial)
                    // Subtle distortion using scale
                    Circle()
                        .fill(Color.white.opacity(0.15))
                        .scaleEffect(pressed ? 1.3 : 1.0)
                        .blur(radius: 12)
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .scaleEffect(pressed ? 0.94 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.28, blendDuration: 0.1), value: pressed)
            .onLongPressGesture(minimumDuration: 0.0, pressing: { inProgress in
                pressed = inProgress
            }, perform: {})
            .padding()
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.3)
        LiquidGlassButton()
            .padding()
    }
}
