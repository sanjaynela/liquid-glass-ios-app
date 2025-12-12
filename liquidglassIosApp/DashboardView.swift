import SwiftUI

struct DashboardView: View {
    // Dashboard showing cards in a grid/list
    var body: some View {
        NavigationView {
            ZStack {
                LiquidBackground()
                
                ScrollView {
                    VStack(spacing: 30) {
                        // Header greeting - Extra padding for the floating nav
                        HStack {
                            VStack(alignment: .leading, spacing: 5) {
                                Text("Good Morning,")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Text("Sanjay")
                                    .font(.system(size: 34, weight: .bold))
                            }
                            Spacer()
                            Circle()
                                .fill(Color.white.opacity(0.3))
                                .frame(width: 50, height: 50)
                                .overlay(Image(systemName: "bell.fill").foregroundStyle(.white))
                                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 5)
                                .overlay(
                                    Circle().stroke(Color.white.opacity(0.2), lineWidth: 1)
                                )
                        }
                        .padding(.horizontal)
                        .padding(.top, 20)
                        
                        // Featured Card
                        VStack(alignment: .leading) {
                            Text("Featured")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            LiquidGlassCard {
                                HStack {
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text("Daily Insight")
                                            .font(.caption)
                                            .foregroundStyle(.white.opacity(0.7))
                                            .textCase(.uppercase)
                                        
                                        Text("Focus Flow")
                                            .font(.title2)
                                            .bold()
                                            .foregroundStyle(.white)
                                        
                                        Text("Keep your momentum going.")
                                            .font(.subheadline)
                                            .foregroundStyle(.white.opacity(0.8))
                                    }
                                    Spacer()
                                    Image(systemName: "flame.fill")
                                        .font(.system(size: 40))
                                        .foregroundStyle(
                                            LinearGradient(colors: [.orange, .yellow], startPoint: .top, endPoint: .bottom)
                                        )
                                        .shadow(color: .orange.opacity(0.5), radius: 10)
                                }
                                .padding(25)
                            }
                            .frame(height: 160)
                            .padding(.horizontal)
                        }
                        
                        // Charts Section
                        VStack(alignment: .leading) {
                            Text("Weekly Activity")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            ActivityChart()
                                .padding(.horizontal)
                        }
                        
                        // Action Tiles (Replacements for "Tap Me")
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 15) {
                                NavigationLink(destination: NewProjectView()) {
                                    ActionTile(icon: "plus.circle.fill", title: "New Project", color: .blue)
                                }
                                
                                NavigationLink(destination: OpenFileView()) {
                                    ActionTile(icon: "doc.text.fill", title: "Open File", color: .purple)
                                }
                                
                                NavigationLink(destination: TeamView()) {
                                    ActionTile(icon: "person.2.fill", title: "Team", color: .green)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 10)
                        }
                        
                        // Your Spaces Grid
                        VStack(alignment: .leading) {
                            Text("Your Spaces")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                                ForEach(MockData.spaces) { space in
                                    NavigationLink(destination: SpaceDetailView(space: space)) {
                                        VStack {
                                            Circle()
                                                .fill(space.color.opacity(0.2))
                                                .frame(width: 60, height: 60)
                                                .overlay(
                                                    Image(systemName: space.icon)
                                                        .font(.title2)
                                                        .foregroundStyle(space.color)
                                                )
                                                .shadow(color: space.color.opacity(0.3), radius: 8)
                                            
                                            Text(space.name)
                                                .font(.subheadline)
                                                .fontWeight(.semibold)
                                                .foregroundStyle(.primary)
                                            
                                            Text(space.description)
                                                .font(.caption2)
                                                .foregroundStyle(.secondary)
                                                .multilineTextAlignment(.center)
                                        }
                                        .padding()
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 150)
                                        .background(BlurView(style: .systemUltraThinMaterial))
                                        .clipShape(RoundedRectangle(cornerRadius: 24))
                                        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 5)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 24)
                                                .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                        )
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                        
                        // Bottom spacer for TabBar
                        Spacer().frame(height: 100)
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .accentColor(.white) // Ensure back buttons are visible/white
    }
}

struct ActionTile: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading) {
            Image(systemName: icon)
                .font(.title)
                .foregroundStyle(color)
            Spacer()
            Text(title)
                .font(.headline)
        }
        .padding()
        .frame(width: 140, height: 100)
        .background(BlurView(style: .systemThinMaterial))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.2), lineWidth: 1)
        )
    }
}

#Preview {
    DashboardView()
}
