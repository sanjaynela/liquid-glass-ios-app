import SwiftUI

// MARK: - New Project View
struct NewProjectView: View {
    @State private var projectName = ""
    @State private var projectDesc = ""
    
    var body: some View {
        ZStack {
            LiquidBackground()
            
            VStack(spacing: 25) {
                Text("New Project")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                
                VStack(spacing: 20) {
                    LiquidGlassTextField(placeholder: "Project Name", text: $projectName)
                    LiquidGlassTextField(placeholder: "Description", text: $projectDesc)
                }
                .padding()
                
                Button(action: {}) {
                    Text("Create Project")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.gradient)
                        .clipShape(Capsule())
                        .shadow(radius: 5)
                }
                .padding()
                
                Spacer()
            }
        }
    }
}

// MARK: - Open File View
struct OpenFileView: View {
    let files = ["Design_System_v2.sketch", "Q4_Report.pdf", "Logo_Assets.zip", "Meeting_Notes.txt"]
    
    var body: some View {
        ZStack {
            LiquidBackground()
            
            VStack {
                Text("Recent Files")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                
                ScrollView {
                    VStack(spacing: 15) {
                        ForEach(files, id: \.self) { file in
                            HStack {
                                Image(systemName: "doc.fill")
                                    .foregroundStyle(.purple)
                                    .font(.title2)
                                Text(file)
                                    .fontWeight(.medium)
                                Spacer()
                                Image(systemName: "ellipsis")
                            }
                            .padding()
                            .background(BlurView(style: .systemUltraThinMaterial))
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                    }
                    .padding()
                }
            }
        }
    }
}

// MARK: - Team View
struct TeamView: View {
    let teamMembers = ["Alice", "Bob", "Charlie", "Diana"]
    
    var body: some View {
        ZStack {
            LiquidBackground()
            
            VStack {
                Text("Team Members")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                
                ScrollView {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        ForEach(teamMembers, id: \.self) { member in
                            VStack {
                                Circle()
                                    .fill(Color.green.opacity(0.2))
                                    .frame(width: 60, height: 60)
                                    .overlay(Text(member.prefix(1)).font(.title).bold().foregroundColor(.green))
                                
                                Text(member)
                                    .fontWeight(.semibold)
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(BlurView(style: .systemUltraThinMaterial))
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        }
                    }
                    .padding()
                }
            }
        }
    }
}

// MARK: - Space Detail View
struct SpaceDetailView: View {
    let space: Space
    
    var body: some View {
        ZStack {
            LiquidBackground()
            
            VStack(spacing: 20) {
                // Header
                VStack {
                    Circle()
                        .fill(space.color.opacity(0.2))
                        .frame(width: 80, height: 80)
                        .overlay(
                            Image(systemName: space.icon)
                                .font(.largeTitle)
                                .foregroundStyle(space.color)
                        )
                        .shadow(color: space.color.opacity(0.3), radius: 10)
                    
                    Text(space.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text(space.description)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 40)
                
                Divider()
                
                // Placeholder Content
                Text("Space Content")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                
                ScrollView {
                    VStack(spacing: 15) {
                        ForEach(0..<5) { i in
                            HStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(space.color.opacity(0.3))
                                    .frame(width: 40, height: 40)
                                Text("Item \(i+1)")
                                Spacer()
                            }
                            .padding()
                            .background(BlurView(style: .systemUltraThinMaterial))
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                    }
                    .padding()
                }
                
                Spacer()
            }
        }
    }
}
