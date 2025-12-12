import SwiftUI

struct LiquidGlassCard<Content: View>: View {
    @State private var tilt: CGSize = .zero
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    // A card with gentle depth distortion and drag interaction
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .fill(.ultraThinMaterial)
            
            content
        }
        .background(
            Circle()
                .fill(Color.white.opacity(0.1))
                .offset(x: tilt.width * 0.12, y: tilt.height * 0.12)
                .blur(radius: 18)
        )
        .clipShape(RoundedRectangle(cornerRadius: 25))
        .gesture(
            DragGesture()
                .onChanged { value in
                    tilt = value.translation
                }
                .onEnded { _ in
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.32)) {
                        tilt = .zero
                    }
                }
        )
        .rotation3DEffect(
            .degrees(Double(tilt.width / 10)),
            axis: (x: 0, y: 1, z: 0)
        )
        .rotation3DEffect(
            .degrees(Double(-tilt.height / 10)),
            axis: (x: 1, y: 0, z: 0)
        )
    }
}

#Preview {
    ZStack {
        Color.blue.opacity(0.2)
        LiquidGlassCard {
            Text("Preview Card")
                .padding()
        }
        .padding()
    }
}
