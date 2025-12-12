import SwiftUI

struct MainTabView: View {
    @Binding var isLoggedIn: Bool
    @State private var selection = 0
    @State private var isExpanded = false
    
    // Custom tab bar functionality
    var body: some View {
        ZStack(alignment: .bottom) {
            
            // Tab Content
            TabView(selection: $selection) {
                DashboardView()
                    .tag(0)
                
                ExploreView()
                    .tag(1)
                
                ProfileView(isLoggedIn: $isLoggedIn)
                    .tag(2)
            }
            .onAppear {
                UITabBar.appearance().isHidden = true
            }
            
            // Floating Collapsible Nav
            HStack {
                if isExpanded {
                    // Expanded Mode: Show all icons
                    HStack(spacing: 30) {
                        TabButton(imageName: "house.fill", title: "Home", isSelected: selection == 0) {
                            selection = 0
                            // Optional: auto-collapse after selection? Let's keep it manual or auto-collapse after delay
                        }
                        
                        TabButton(imageName: "safari.fill", title: "Explore", isSelected: selection == 1) {
                            selection = 1
                        }
                        
                        TabButton(imageName: "person.fill", title: "Profile", isSelected: selection == 2) {
                            selection = 2
                        }
                    }
                    .transition(.scale.combined(with: .opacity))
                } else {
                    // Collapsed Mode: Show only Home icon (as requested "only showing the home icon")
                    // OR show active icon? Request says "only showing the home icon as shown in liquid glass".
                    // Let's interpret "Home icon" as the main menu trigger which opens the nav.
                    Button {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            isExpanded = true
                        }
                    } label: {
                        Image(systemName: "house.fill") // Using house as the "Menu" anchor
                            .font(.system(size: 24))
                            .foregroundStyle(.white)
                            .padding(12)
                            .background(Color.blue.opacity(0.8))
                            .clipShape(Circle())
                            .shadow(radius: 5)
                    }
                }
            }
            .padding(isExpanded ? 15 : 0)
            .background(
                Group {
                    if isExpanded {
                        BlurView(style: .systemThinMaterialDark)
                            .clipShape(Capsule())
                            .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 5)
                            .onTapGesture {
                                // Collapse on tapping background?
                                withAnimation {
                                    isExpanded = false
                                }
                            }
                    }
                }
            )
            .padding(.horizontal)
            .padding(.bottom, 20)
            .onChange(of: selection) { _ in
                 // Auto-collapse on selection if desired, or keep open. User didn't specify, but "collapsible" implies it can close.
                 // let's auto collapse for cleaner ux
                 withAnimation {
                     isExpanded = false
                 }
            }
        }
        .ignoresSafeArea(.keyboard)
    }
}

struct TabButton: View {
    let imageName: String
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: imageName)
                    .font(.system(size: 24))
                    .foregroundStyle(isSelected ? .white : .gray)
                    .symbolEffect(.bounce, value: isSelected)
                
                Text(title)
                    .font(.caption2)
                    .foregroundStyle(isSelected ? .white : .gray.opacity(0.8))
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
            .frame(width: 50)
        }
    }
}

#Preview {
    MainTabView(isLoggedIn: .constant(true))
}
