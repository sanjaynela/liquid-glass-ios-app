import SwiftUI

struct ContentView: View {
    @State private var isLoggedIn = false
    
    // Main entry point handling authentication state
    var body: some View {
        Group {
            if isLoggedIn {
                MainTabView(isLoggedIn: $isLoggedIn)
                    .transition(.opacity)
            } else {
                LoginView(isLoggedIn: $isLoggedIn)
                    .transition(.move(edge: .bottom))
            }
        }
        .animation(.spring(response: 0.5, dampingFraction: 0.8), value: isLoggedIn)
    }
}

#Preview {
    ContentView()
}
