import SwiftUI

struct ExploreView: View {
    @State private var searchText = ""
    
    // Explore page with rich card content and floating search
    var body: some View {
        ZStack(alignment: .bottom) {
            LiquidBackground()
            
            ScrollView {
                VStack(spacing: 30) {
                    Text("Explore")
                        .font(.system(size: 40, weight: .bold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                        .padding(.top, 50)
                    
                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 20)], spacing: 25) {
                        ForEach(MockData.trends.filter { searchText.isEmpty || $0.title.localizedCaseInsensitiveContains(searchText) }) { trend in
                            HStack(spacing: 20) {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(trend.imageColor.gradient)
                                    .frame(width: 80, height: 80)
                                    .shadow(color: trend.imageColor.opacity(0.4), radius: 8, x: 0, y: 5)
                                
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(trend.title)
                                        .font(.headline)
                                        .fontWeight(.bold)
                                    Text(trend.subtitle)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.secondary)
                            }
                            .padding()
                            .background(BlurView(style: .systemUltraThinMaterial))
                            .clipShape(RoundedRectangle(cornerRadius: 25))
                            .overlay(
                                RoundedRectangle(cornerRadius: 25)
                                    .stroke(Color.white.opacity(0.4), lineWidth: 1)
                            )
                        }
                    }
                    .padding(.horizontal)
                    
                    // Space for floating search bar
                    Spacer().frame(height: 120)
                }
            }
            
            // Floating Liquid Glass Search Bar
            LiquidSearchBar(text: $searchText)
                .padding(.bottom, 80) // Above the tab bar area
        }
    }
}

#Preview {
    ExploreView()
}
