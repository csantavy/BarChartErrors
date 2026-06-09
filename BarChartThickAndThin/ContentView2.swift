import Charts
import SwiftUI

struct ScoreSum: Identifiable, Hashable {
    let id = UUID()
    let score: Int
    let count: Int
}

extension ScoreSum {
    static let mockData: [ScoreSum] =
        [
            ScoreSum(score: 0, count: 0),
            ScoreSum(score: 1, count: 0),
            ScoreSum(score: 2, count: 0),
            ScoreSum(score: 3, count: 0),
            ScoreSum(score: 4, count: 0),
            ScoreSum(score: 5, count: 0),
            ScoreSum(score: 6, count: 2),
            ScoreSum(score: 7, count: 5),
            ScoreSum(score: 8, count: 16),
            ScoreSum(score: 9, count: 26),
            ScoreSum(score: 10, count: 11),
        ]
}

struct ThreeChartsView: View {
    var body: some View {
        ThickBarView1()
        Divider()
        ThinBarView1()
        Divider()
        ThinBarDomainView1()
    }
}

struct ThickBarView1: View {
    private let data = ScoreSum.mockData

    var body: some View {
        VStack {
            Text("Thick Bars")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", "\($0.score)"),
                        y: .value("Count", $0.count)
                    )
                }
            }
            .frame(height: 200)
        }
    }
}

struct ThinBarView1: View {
    private let data = ScoreSum.mockData

    var body: some View {
        VStack {
            Text("Thin Bars")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", $0.score),
                        y: .value("Count", $0.count)
                    )
                }
            }
            .frame(height: 200)
        }
    }
}

struct ThinBarDomainView1: View {
    private let data = ScoreSum.mockData

    var body: some View {
        VStack {
            Text("Thin Bars With a Domain")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", $0.score),
                        y: .value("Count", $0.count)
                    )
                }
            }
            .chartXScale(domain: [6, 10])
            .frame(height: 200)
        }
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    ThreeChartsView()
}
