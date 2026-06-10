import Charts
import SwiftUI

struct ScoreSummaries: Identifiable, Hashable {
    let id = UUID()
    let score: Int
    let count: Int
}

extension ScoreSummaries {
    static let mockData: [ScoreSummaries] =
        [
            ScoreSummaries(score: 0, count: 0),
            ScoreSummaries(score: 1, count: 0),
            ScoreSummaries(score: 2, count: 0),
            ScoreSummaries(score: 3, count: 0),
            ScoreSummaries(score: 4, count: 0),
            ScoreSummaries(score: 5, count: 0),
            ScoreSummaries(score: 6, count: 2),
            ScoreSummaries(score: 7, count: 5),
            ScoreSummaries(score: 8, count: 16),
            ScoreSummaries(score: 9, count: 26),
            ScoreSummaries(score: 10, count: 11),
        ]
}

struct IntIntView: View {
    private let data = ScoreSummaries.mockData

    let chartCode = """
    Chart {
        ForEach(data) {
            BarMark(
                x: value("Score", $0.score),
                y: .value("Count", $0.count)
                )
        }
    }     
    """

    var body: some View {
        VStack {
            Text("Int - Int Chart")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", $0.score),
                        y: .value("Count", $0.count)
                    )
                }
            }
            .frame(width: 400, height: 300)
            Text(chartCode)
                .fontDesign(Font.Design.monospaced)
                .frame(width: 600, height: 300)
        }
    }
}

struct IntIntDomainView: View {
    private let data = ScoreSummaries.mockData

    let chartCode = """
    Chart {
        ForEach(data) {
            BarMark(
                x: .value("Score", $0.score),
                y: .value("Count", $0.count)
            )
        }
    }
    .chartXScale(domain: [6, 10])
    """

    var body: some View {
        VStack {
            Text("Int - Int Domain Chart")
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
            .frame(width: 400, height: 300)
            Text(chartCode)
                .fontDesign(Font.Design.monospaced)
                .frame(width: 600, height: 300)
        }
    }
}

struct StringIntView: View {
    private let data = ScoreSummaries.mockData

    let chartCode = """
    Chart {
        ForEach(data) {
            BarMark(
                x: .value("Score", "\\($0.score)"),
                y: .value("Count", $0.count)
            )
        }
    } 
    """

    var body: some View {
        VStack {
            Text("String - Int Chart")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", "\($0.score)"),
                        y: .value("Count", $0.count)
                    )
                }
            }
            .frame(width: 400, height: 300)
            Text(chartCode)
                .fontDesign(Font.Design.monospaced)
                .frame(width: 600, height: 300)
        }
    }
}

struct StringIntDomainView: View {
    private let data = ScoreSummaries.mockData

    let chartCode = """
    Chart {
        ForEach(data) {
            BarMark(
                x: .value("Score", "\\($0.score)"),
                y: .value("Count", $0.count)
            )
        }
    }
    .chartXScale(domain: [6, 10])
    """

    var body: some View {
        VStack {
            Text("String - Int Domain Chart")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", "\($0.score)"),
                        y: .value("Count", $0.count)
                    )
                }
            }
            .chartXScale(domain: [6, 10])
            .frame(width: 400, height: 300)
            Text(chartCode)
                .fontDesign(Font.Design.monospaced)
                .frame(width: 600, height: 300)
        }
    }
}

struct IntStringView: View {
    private let data = ScoreSummaries.mockData

    let chartCode = """
    Chart {
        ForEach(data) {
            BarMark(
                x: .value("Score", $0.score),
                y: .value("Count", "\\($0.count)")
            )
        }
    } 
    """

    var body: some View {
        VStack {
            Text("Int - String Chart")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", $0.score),
                        y: .value("Count", "\($0.count)")
                    )
                }
            }
            .frame(width: 400, height: 300)
            Text(chartCode)
                .fontDesign(Font.Design.monospaced)
                .frame(width: 600, height: 300)
        }
    }
}

struct IntStringDomainView: View {
    private let data = ScoreSummaries.mockData

    let chartCode = """
    Chart {
        ForEach(data) {
            BarMark(
                x: .value("Score", $0.score),
                y: .value("Count", "\\($0.count)")
            )
        }
    }
    .chartXScale(domain: [6, 10])
    """

    var body: some View {
        VStack {
            Text("Int - String Domain Chart")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", $0.score),
                        y: .value("Count", "\($0.count)")
                    )
                }
            }
            .chartXScale(domain: [6, 10])
            .frame(width: 400, height: 300)
            Text(chartCode)
                .fontDesign(Font.Design.monospaced)
                .frame(width: 600, height: 300)
        }
    }
}

struct StringStringView: View {
    private let data = ScoreSummaries.mockData

    let chartCode = """
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", "\\($0.score)"),
                        y: .value("Count", "\\($0.count)")
                    )
                }
            }
            .chartXScale(domain: [6, 10])

    """

    var body: some View {
        VStack {
            Text("String - String View")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", "\($0.score)"),
                        y: .value("Count", "\($0.count)")
                    )
                }
            }
            .frame(width: 400, height: 300)
            Text(chartCode)
                .fontDesign(Font.Design.monospaced)
                .frame(width: 600, height: 300)
        }
    }
}

struct StringStringDomainView: View {
    private let data = ScoreSummaries.mockData

    let chartCode = """
    Chart {
        ForEach(data) {
            BarMark(
                x: .value("Score", "\\($0.score)"),
                y: .value("Count", "\\($0.count)")
            )
        }
    }
    .chartXScale(domain: [6, 10])
    """

    var body: some View {
        VStack {
            Text("String - String Domain Chart")
                .font(.title3)
            Chart {
                ForEach(data) {
                    BarMark(
                        x: .value("Score", "\($0.score)"),
                        y: .value("Count", "\($0.count)")
                    )
                }
            }
            .chartXScale(domain: [6, 10])
            .frame(width: 400, height: 300)
            Text(chartCode)
                .fontDesign(Font.Design.monospaced)
                .frame(width: 600, height: 300)
        }
    }
}

struct AllCharts: View {
    var body: some View {
        ScrollView {
            VStack {
                IntIntView()
                Divider()
                IntIntDomainView()
                Divider()
                StringIntView()
                Divider()
                StringIntDomainView()
                Divider()
                IntStringView()
                Divider()
                IntStringDomainView()
                Divider()
                StringStringView()
            }
        }
    }
}

#Preview("Int Int", traits: .sizeThatFitsLayout) {
    IntIntView()
}

#Preview("Int Int Domain", traits: .sizeThatFitsLayout) {
    IntIntDomainView()
}

#Preview("String Int", traits: .sizeThatFitsLayout) {
    StringIntView()
}

#Preview("String Int Domain", traits: .sizeThatFitsLayout) {
    StringIntDomainView()
}

#Preview("Int String", traits: .sizeThatFitsLayout) {
    IntStringView()
}

#Preview("Int String Domain", traits: .sizeThatFitsLayout) {
    IntStringDomainView()
}

#Preview("String String", traits: .sizeThatFitsLayout) {
    StringStringView()
}

#Preview("String String Domain", traits: .sizeThatFitsLayout) {
    StringStringDomainView()
}

// #Preview("All Charts", traits: .sizeThatFitsLayout) {
//    IntIntView()
//    IntIntDomainView()
//    StringIntView()
//    StringIntDomainView()
//    IntStringView()
//    IntStringDomainView()
//    StringStringView()
//    StringStringDomainView()
// }

#Preview("All Charts") {
    AllCharts()
}
