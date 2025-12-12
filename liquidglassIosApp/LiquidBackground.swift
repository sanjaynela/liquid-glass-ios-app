import SwiftUI

struct LiquidBackground: View {
    var body: some View {
        ZStack {
            // Rich animated background
            LinearGradient(
                colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1), Color.pink.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Floating blobs for glass effect
            GeometryReader { proxy in
                Circle()
                    .fill(Color.blue.opacity(0.2))
                    .blur(radius: 60)
                    .frame(width: 200, height: 200)
                    .position(x: proxy.size.width * 0.2, y: proxy.size.height * 0.2)
                
                Circle()
                    .fill(Color.purple.opacity(0.2))
                    .blur(radius: 60)
                    .frame(width: 250, height: 250)
                    .position(x: proxy.size.width * 0.8, y: proxy.size.height * 0.6)
            }
        }
    }
}

#Preview {
    LiquidBackground()
}
