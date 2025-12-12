import SwiftUI

struct LiquidGlassTextField: View {
    var placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    
    // Custom TextField with glass background
    var body: some View {
        ZStack(alignment: .leading) {
            // Glass Background
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)
            
            // Refraction Highlight
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    LinearGradient(
                        colors: [.white.opacity(0.5), .white.opacity(0.1)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
            
            if isSecure {
                SecureField(placeholder, text: $text)
                    .padding()
            } else {
                TextField(placeholder, text: $text)
                    .padding()
            }
        }
        .frame(height: 55)
    }
}

#Preview {
    ZStack {
        Color.black.opacity(0.1)
        LiquidGlassTextField(placeholder: "Username", text: .constant(""))
            .padding()
    }
}
