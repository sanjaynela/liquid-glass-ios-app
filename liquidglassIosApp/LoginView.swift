import SwiftUI

struct LoginView: View {
    @Binding var isLoggedIn: Bool
    @State private var username = ""
    @State private var password = ""
    @State private var animateBlob1 = false
    @State private var animateBlob2 = false
    
    // Login screen with liquid background animations
    var body: some View {
        ZStack {
            // Darker premium background
            LinearGradient(colors: [.black, .purple.opacity(0.3), .blue.opacity(0.1)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            // Moving Blobs
            Group {
                Circle()
                    .fill(Color.blue.opacity(0.4))
                    .frame(width: 300, height: 300)
                    .blur(radius: 80)
                    .offset(x: animateBlob1 ? -120 : 120, y: -250)
                
                Circle()
                    .fill(Color.purple.opacity(0.4))
                    .frame(width: 280, height: 280)
                    .blur(radius: 70)
                    .offset(x: animateBlob2 ? 100 : -50, y: 200)
            }
            .animation(.easeInOut(duration: 8).repeatForever(autoreverses: true), value: animateBlob1)
            
            VStack {
                Spacer()
                
                // Glass Card Container
                VStack(spacing: 35) {
                    // Header
                    VStack(spacing: 5) {
                        Text("Liquid Glass")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                        
                        Text("Welcome back, designer.")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                    
                    // Inputs
                    VStack(spacing: 20) {
                        LiquidGlassTextField(placeholder: "Email / Username", text: $username)
                        LiquidGlassTextField(placeholder: "Password", text: $password, isSecure: true)
                    }
                    
                    // Login Button
                    Button {
                        withAnimation {
                            isLoggedIn = true
                        }
                    } label: {
                        Text("Sign In")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .background(
                                LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                            )
                            .clipShape(Capsule())
                            .shadow(color: .blue.opacity(0.5), radius: 15, x: 0, y: 5)
                            .overlay(
                                Capsule().stroke(Color.white.opacity(0.2), lineWidth: 1)
                            )
                    }
                }
                .padding(40)
                .background(
                    BlurView(style: .systemUltraThinMaterialDark)
                        .clipShape(RoundedRectangle(cornerRadius: 35))
                        .overlay(
                            RoundedRectangle(cornerRadius: 35)
                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                        )
                )
                .padding(.horizontal, 20)
                .shadow(color: .black.opacity(0.2), radius: 20)
                
                Spacer()
                
                Text("Don't have an account? Sign up")
                    .font(.footnote)
                    .foregroundStyle(.white.opacity(0.5))
            }
        }
        .onAppear {
            animateBlob1 = true
            animateBlob2 = true
        }
    }
}

#Preview {
    LoginView(isLoggedIn: .constant(false))
}
