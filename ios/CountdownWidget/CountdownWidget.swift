import WidgetKit
import SwiftUI

// MARK: - Entry
struct SimpleEntry: TimelineEntry {
    let date: Date
    let title: String
    let coverPath: String?
    let countdownEnabled: Bool
}

// MARK: - Provider
struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), title: "Our Wedding", coverPath: nil, countdownEnabled: true)
    }
    
    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = loadEntry()
        completion(entry)
    }
    
    func getTimeline(in context: Context, completion: @escaping (Timeline<SimpleEntry>) -> ()) {
        let entry = loadEntry()
        
        // Refresh every 30 minutes
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: Date())!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }
    
    private func loadEntry() -> SimpleEntry {
        guard let defaults = UserDefaults(suiteName: "group.de.perfect.weddingplanner") else {
            return SimpleEntry(date: Date(), title: "App Group Error", coverPath: nil, countdownEnabled: false)
        }

        let title = defaults.string(forKey: "title") ?? "Our Special Day"
        let coverPath = defaults.string(forKey: "cover")
        let countdownEnabled = defaults.bool(forKey: "countdown_enabled")

        // Debug print
        print("📱 Widget loading - Title: \(title), CoverPath: \(coverPath ?? "nil")")

        return SimpleEntry(date: Date(), title: title, coverPath: coverPath, countdownEnabled: countdownEnabled)
    }
}

// MARK: - View
struct CountdownWidgetEntryView: View {
    let entry: SimpleEntry
    
    var body: some View {
        VStack(spacing: 8) {
            VStack {
                if let localPath = entry.coverPath { // ← This is now a LOCAL path
                    // Check if file exists at LOCAL path
                    if FileManager.default.fileExists(atPath: localPath),
                       let imageData = try? Data(contentsOf: URL(fileURLWithPath: localPath)),
                       let uiImage = UIImage(data: imageData) {
                        
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 60, height: 60)
                            .clipShape(Circle())
                    } else {
                        // Fallback if local file doesn't exist
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 30, height: 30)
                    }
                }
                
                Text(entry.title)
                    .font(.headline)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                LinearGradient(
                    colors: [Color.blue, Color.purple],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        }
    }}

// MARK: - Widget
struct CountdownWidget: Widget {
    let kind: String = "CountdownWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            CountdownWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Wedding Countdown")
        .description("Shows your wedding countdown with photo.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Preview
#Preview(as: .systemSmall) {
    CountdownWidget()
} timeline: {
    SimpleEntry(date: .now, title: "Sarah & John's Wedding", coverPath: nil, countdownEnabled: true)
    SimpleEntry(date: .now, title: "Countdown Disabled", coverPath: nil, countdownEnabled: false)
}
