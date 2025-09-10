import Charts
import SwiftUI

struct Workout: Identifiable {
    var id = UUID()
    var day: String
    var minutes: Double
}

extension Workout {
    static let workouts: [Workout] = [
        Workout(day: "Mon", minutes: 32),
        Workout(day: "Tue", minutes: 45),
        Workout(day: "W", minutes: 56),
        Workout(day: "Thu", minutes: 15),
        Workout(day: "Fri", minutes: 65),
        Workout(day: "Sat", minutes: 8),
        Workout(day: "Sun", minutes: 10),
    ]
}

struct ScoreSummary: Identifiable, Hashable {
    let id = UUID()
    let score: Decimal
    let count: Int
}

extension ScoreSummary {
    static func mockData() -> [ScoreSummary] {
        [
//            ScoreSummary(score: 0, count: 0),
//            ScoreSummary(score: 1, count: 0),
//            ScoreSummary(score: 2, count: 0),
//            ScoreSummary(score: 3, count: 0),
//            ScoreSummary(score: 4, count: 0),
//            ScoreSummary(score: 5, count: 0),
            ScoreSummary(score: 6, count: 2),
            ScoreSummary(score: 7, count: 5),
            ScoreSummary(score: 8, count: 16),
            ScoreSummary(score: 9, count: 26),
            ScoreSummary(score: 10, count: 11),
        ]
    }
}

struct ContentView: View {
    var body: some View {
        ThickBarView()
        Divider()
        ThinBarView()
        Divider()
        ThinBarDomainView()
    }
}

struct ThickBarView: View {
    private let data = ScoreSummary.mockData()

    var body: some View {
        VStack {
            Text("Thick Bars")
                .font(.title)
            Chart {
                ForEach(Workout.workouts) { workout in
                    BarMark(
                        x: .value("Day", workout.day),
                        y: .value("Minutes", workout.minutes)
                    )
                }
            }
            .frame(height: 200)
        }
    }
}

struct ThinBarView: View {
    private let data = ScoreSummary.mockData()

    var body: some View {
        VStack {
            Text("Thin Bars")
                .font(.title)
            Chart {
                ForEach(data) { dataPoint in
                    BarMark(
                        x: .value("Score", dataPoint.score),
                        y: .value("Count", dataPoint.count)
                    )
                }
            }
             .frame(height: 200)
        }
    }
}

struct ThinBarDomainView: View {
    private let data = ScoreSummary.mockData()

    var body: some View {
        VStack {
            Text("Thin Bars With a Domain")
                .font(.title)
            Chart {
                ForEach(data) { dataPoint in
                    BarMark(
                        x: .value("Score", dataPoint.score),
                        y: .value("Count", dataPoint.count)
                    )
                }
            }
            .chartXScale(domain: [6, 10])
            .frame(height: 200)
        }
    }
}


#Preview(traits: .sizeThatFitsLayout) {
    ContentView()
}
