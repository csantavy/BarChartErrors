import SwiftUI

struct ChartDataModelView: View {
    var data: [ScoreSummaries]

    var body: some View {
        Table(data) {
            TableColumn("Score") { datum in
                Text(datum.score, format: .number)
            }
            TableColumn("Shot count") { datum in
                Text(datum.count, format: .number)
            }
        }
        .frame(width: 300)
    }
}


struct HeaderRowView: View {
    var texts: [String]

    var body: some View {
        HStack(spacing: 2.0) {
            ForEach(texts, id: \.self) { text in
                Text(text)
                    .padding(4)
                    .frame(maxWidth: .infinity)
                    .background(.quaternary)
            }
        }
        .font(.headline)
        .mask(UnevenRoundedRectangle(topLeadingRadius: 8, topTrailingRadius: 8))
    }
}

//#Preview {
//    VStack(spacing: 24.0) {
//        HeaderRowView(texts: ["label", "value"])
//        HeaderRowView(texts: ["series", "label", "value"])
//    }
//    .padding()
//}
//


#Preview {
    ChartDataModelView(data: ScoreSummaries.mockData)
}
