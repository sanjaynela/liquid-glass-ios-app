import SwiftUI

struct LiquidSearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            
            TextField("Search...", text: $text)
                .foregroundColor(.primary)
        }
        .padding()
        .background(BlurView(style: .systemUltraThinMaterial))
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)
        .padding()
    }
}

#Preview {
    ZStack {
        Color.blue
        LiquidSearchBar(text: .constant(""))
    }
}
