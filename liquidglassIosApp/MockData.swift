import SwiftUI

struct Space: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let color: Color
    let icon: String
}

struct Trend: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let imageColor: Color
}

struct MockData {
    static let spaces = [
        Space(name: "Design System", description: "UI Components & Assets", color: .purple, icon: "swatchpalette.fill"),
        Space(name: "Marketing", description: "Q4 Campaigns", color: .blue, icon: "megaphone.fill"),
        Space(name: "Development", description: "Sprint 24 Tasks", color: .green, icon: "hammer.fill"),
        Space(name: "Ideas", description: "Brainstorming", color: .orange, icon: "lightbulb.fill")
    ]
    
    static let trends = [
        Trend(title: "Glassmorphism 2.0", subtitle: "The evolution of transparency in UI", imageColor: .cyan),
        Trend(title: "Neumorphism", subtitle: "Soft shadows and depth", imageColor: .pink),
        Trend(title: "Aurora Backgrounds", subtitle: "Moving gradients and mesh visuals", imageColor: .indigo),
        Trend(title: "Micro-interactions", subtitle: "Adding delight to small actions", imageColor: .teal),
        Trend(title: "Dark Mode Typography", subtitle: "Legibility in low light", imageColor: .gray)
    ]
}
