# Liquid Glass iOS App 💧✨

A premium iOS sample application showcasing **"Liquid Glass"** design—a modern evolution of glassmorphism that combines frosted glass textures with fluid, organic background animations and vibrant, high-saturation gradients.

<p align="center">
  <img src="IMG_3096.PNG" alt="Dashboard" width="300" />
</p>

## 📱 App Overview

This project demonstrates how to build a high-fidelity, visually rich UI in **SwiftUI**. It features a custom collapsible navigation system, interactive dashboards with data visualization, and a "liquid" theme that permeates every screen.

### Key Features
- **Fluid Backgrounds**: Continuously animating blobs that create a "liquid" feel behind glass layers.
- **Glassmorphism 2.0**: High-blur, ultra-thin material layers with subtle white borders and soft shadows.
- **Collapsible Navigation**: A custom floating "pill" tab bar that expands and collapses.
- **Interactive Dashboard**: Functional action tiles and grid layouts with navigation.
- **Real-time Search**: A glass-styled search bar that filters content dynamically.

---

## 🎨 Liquid Glass Design Methodology

"Liquid Glass" differs from standard flat design or basic glassmorphism by creating a sense of depth and movement.

<p align="center">
  <img src="IMG_3095.PNG" alt="Login Screen" width="300" />
  <br>
  <em>The Login Screen demonstrating the layered glass effect over animated blobs.</em>
</p>

### Core Principles Used:
1.  **Layering**: Content sits on top of blurred layers, which sit on top of moving backgrounds.
2.  **Translucency**: Views use `.ultraThinMaterial` or custom blur styles to let the colorful background bleed through.
3.  **Organic Motion**: The `LiquidBackground` component uses SwiftUI animations to move colored circles (`Blobs`) in random patterns, creating a "lava lamp" effect that makes the app feel alive.
4.  **Vibrant Gradients**: We avoid flat colors in favor of `LinearGradient` with high-contrast colors (Purple, Blue, Cyan, Orange) to maximize the effect of the blur filters.

---

## 🛠 Code & Architecture

### 1. Navigation Architecture
The app moves away from the standard `UITabBar` in favor of a custom implementation.

#### Custom Floating Tab Bar (`MainTabView.swift`)
Instead of a static bottom bar, we implemented a **Floating Capsule**:
- **State Management**: Uses `@State private var isExpanded` to toggle between a compact "Home" icon and the full menu.
- **Animation**: Uses `.spring()` animations to smoothly expand the capsule and reveal labels.

<p align="center">
  <img src="IMG_3101.PNG" alt="Expanded Navigation" width="300" />
</p>

#### view-to-View Navigation
We use slightly different patterns for different interactions:
- **Tab Switching**: Handled by the `TabView` selection state in `MainTabView`.
- **Drill-down Navigation**: The `DashboardView` is wrapped in a `NavigationView`. This allows deep linking to detail pages using `NavigationLink`.

### 2. Search Functionality (`ExploreView.swift`)
The search is "liquid" because it floats above the content and filters in real-time.
- **Component**: `LiquidSearchBar` is a custom view using a glass background.
- **Filtering Logic**: Filters the trend list dynamically as the user types.

<p align="center">
  <img src="IMG_3099.PNG" alt="Search Interface" width="300" />
</p>

### 3. Page Connections & Flow

*   **LoginView**: The entry point. Tapping "Sign In" creates a state change that swaps the root view to the main app.
*   **MainTabView**: The shell that holds the three main tabs.
    *   **Dashboard**: Connects to -> `NewProjectView`, `OpenFileView`, `TeamView`, `SpaceDetailView`.
    *   **Explore**: Connects to -> Drill-down details (simulated with standard cards).
    *   **Profile**: Self-contained settings view.

## 📸 Screen Gallery

<p align="center">
  <img src="IMG_3097.PNG" alt="Explore View" width="280" />
  <img src="IMG_3098.PNG" alt="Profile View" width="280" />
</p>

---

## 📂 Project Structure

- **`LiquidBackground.swift`**: The core component responsible for the animated background used on every screen.
- **`LiquidGlassCard.swift`**: A reusable container for glass-styled content.
- **`DestinationViews.swift`**: Contains the target views for the Dashboard actions.
- **`MockData.swift`**: Holds sample data for Spaces and Trends to populate the UI.

## 🚀 Getting Started

1.  Clone the repository.
2.  Open `liquidglassIosApp.xcodeproj` in Xcode.
3.  Run on an iPhone 15 Pro Simulator for the best experience.

---

*Built with SwiftUI*
