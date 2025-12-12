import SwiftUI

struct LiquidGlassBottomSheet: View {
    @GestureState private var offset: CGFloat = 0
    
    // A bottom sheet that gently bends the background when dragged
    var body: some View {
        VStack {
            Spacer()
            VStack {
                Capsule()
                    .frame(width: 40, height: 6)
                    .foregroundColor(.white.opacity(0.3))
                    .padding(.top, 12)
                Text("Liquid Glass Sheet")
                    .padding()
                Spacer()
            }
            .frame(height: 300)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 30))
            .offset(y: offset)
            .blur(radius: Double(abs(offset)) * 0.05)
            .gesture(
                DragGesture()
                    .updating($offset) { value, state, _ in
                        state = value.translation.height
                    }
            )
            .animation(.spring(response: 0.3, dampingFraction: 0.33), value: offset)
        }
    }
}

#Preview {
    ZStack {
        Color.purple.opacity(0.2)
        LiquidGlassBottomSheet()
    }
}
