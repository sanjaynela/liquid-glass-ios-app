import SwiftUI
import Charts

struct ActivityData: Identifiable {
    let id = UUID()
    let day: String
    let hours: Double
}

struct ActivityChart: View {
    let data: [ActivityData] = [
        .init(day: "Mon", hours: 2),
        .init(day: "Tue", hours: 3.5),
        .init(day: "Wed", hours: 4.5),
        .init(day: "Thu", hours: 1.5),
        .init(day: "Fri", hours: 5),
        .init(day: "Sat", hours: 6.5),
        .init(day: "Sun", hours: 4)
    ]
    
    // A chart showing weekly activity
    var body: some View {
        Chart(data) { item in
            BarMark(
                x: .value("Day", item.day),
                y: .value("Hours", item.hours)
            )
            .foregroundStyle(
                LinearGradient(
                    colors: [.blue, .purple],
                    startPoint: .bottom,
                    endPoint: .top
                )
            )
            .cornerRadius(5)
        }
        .chartXAxis {
            AxisMarks(values: .automatic) { _ in
                AxisValueLabel()
                    .foregroundStyle(.secondary)
            }
        }
        .chartYAxis {
            AxisMarks(position: .leading, values: .automatic) { _ in
                AxisGridLine()
                    .foregroundStyle(.gray.opacity(0.2))
                AxisValueLabel()
                    .foregroundStyle(.secondary)
            }
        }
        .frame(height: 180)
        .padding()
        .background(BlurView(style: .systemUltraThinMaterial))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.1)
        ActivityChart()
            .padding()
    }
}
