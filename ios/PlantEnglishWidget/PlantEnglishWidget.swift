import WidgetKit
import SwiftUI

struct VocabularyEntry: TimelineEntry {
    let date: Date
    let term: String
    let meaning: String
}

struct VocabularyProvider: TimelineProvider {
    private let words: [(String, String)] = [
        ("Pathogen", "Tác nhân gây bệnh"),
        ("Pest", "Sinh vật gây hại"),
        ("Biological control", "Biện pháp sinh học"),
        ("Soil fertility", "Độ phì đất"),
        ("Host plant", "Cây ký chủ"),
        ("Fungicide", "Thuốc trừ nấm"),
        ("Germination", "Sự nảy mầm")
    ]

    func placeholder(in context: Context) -> VocabularyEntry {
        VocabularyEntry(date: Date(), term: "Pathogen", meaning: "Tác nhân gây bệnh")
    }

    func getSnapshot(in context: Context, completion: @escaping (VocabularyEntry) -> Void) {
        completion(entry(for: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<VocabularyEntry>) -> Void) {
        let now = Date()
        let next = Calendar.current.startOfDay(for: now).addingTimeInterval(86400)
        completion(Timeline(entries: [entry(for: now)], policy: .after(next)))
    }

    private func entry(for date: Date) -> VocabularyEntry {
        let day = Calendar.current.ordinality(of: .day, in: .era, for: date) ?? 1
        let item = words[(day - 1) % words.count]
        return VocabularyEntry(date: date, term: item.0, meaning: item.1)
    }
}

struct PlantEnglishWidgetView: View {
    let entry: VocabularyEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("🌱 PLANT ENGLISH · TỪ HÔM NAY")
                .font(.caption2.weight(.bold))
                .foregroundStyle(.green)
            Spacer(minLength: 2)
            Text(entry.term)
                .font(.title2.bold())
                .minimumScaleFactor(0.7)
                .lineLimit(2)
                .foregroundStyle(Color(red: 0.08, green: 0.32, blue: 0.17))
            Text(entry.meaning)
                .font(.body)
                .foregroundStyle(.primary)
                .lineLimit(2)
            Spacer(minLength: 2)
            Text(entry.date, style: .date)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
        .containerBackground(Color(red: 0.91, green: 0.97, blue: 0.91), for: .widget)
    }
}

@main
struct PlantEnglishWidget: Widget {
    let kind = "PlantEnglishWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: VocabularyProvider()) { entry in
            PlantEnglishWidgetView(entry: entry)
        }
        .configurationDisplayName("Plant English")
        .description("Học một từ tiếng Anh chuyên ngành mỗi ngày.")
        .supportedFamilies([.systemMedium, .systemSmall])
    }
}
