import SwiftUI

struct ProfileView: View {
    @Binding var isLoggedIn: Bool
    
    // Profile page with settings
    var body: some View {
        ZStack {
            LiquidBackground()
            
            ScrollView {
                VStack(spacing: 30) {
                    // Avatar & Header
                    VStack(spacing: 15) {
                        ZStack {
                            Circle()
                                .fill(LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 110, height: 110)
                                .blur(radius: 20)
                                .opacity(0.5)
                            
                            Circle()
                                .fill(
                                    LinearGradient(colors: [.purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                                )
                                .frame(width: 120, height: 120)
                                .overlay(
                                    Circle().stroke(.white.opacity(0.5), lineWidth: 2)
                                )
                                .shadow(radius: 10)
                        }
                        
                        VStack(spacing: 5) {
                            Text("Sanjay Nelagadde")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("Premium Member")
                                .font(.caption)
                                .foregroundStyle(
                                    LinearGradient(colors: [.blue, .purple], startPoint: .leading, endPoint: .trailing)
                                )
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(Capsule().fill(.ultraThinMaterial))
                        }
                    }
                    .padding(.top, 40)
                    
                    // Settings Section
                    VStack(spacing: 20) {
                        Text("Settings")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                        
                        VStack(spacing: 15) {
                            ProfileRow(icon: "bell.fill", title: "Notification Settings", color: .orange)
                            ProfileRow(icon: "lock.fill", title: "Privacy & Security", color: .blue)
                            ProfileRow(icon: "drop.fill", title: "Liquid Theme", color: .purple)
                        }
                        .padding(.horizontal)
                    }
                    
                    // Account Section
                    VStack(spacing: 20) {
                        Text("Account")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                        
                        Button(role: .destructive) {
                            withAnimation {
                                isLoggedIn = false
                            }
                        } label: {
                            HStack {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                Text("Log Out")
                            }
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red.opacity(0.8))
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                            .shadow(color: .red.opacity(0.3), radius: 10)
                        }
                        .padding(.horizontal)
                    }
                    
                    Spacer().frame(height: 100)
                }
            }
        }
    }
}

struct ProfileRow: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 36, height: 36)
                .background(color.gradient)
                .clipShape(Circle())
                .shadow(color: color.opacity(0.4), radius: 5)
            
            Text(title)
                .font(.body)
                .foregroundColor(.primary)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(BlurView(style: .systemUltraThinMaterial))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.3), lineWidth: 1)
        )
    }
}

#Preview {
    ProfileView(isLoggedIn: .constant(true))
}
