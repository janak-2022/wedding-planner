import WidgetKit
import SwiftUI

// MARK: - Entry
struct SimpleEntry: TimelineEntry {
    let date: Date
    let title: String
    let cover: String
}

// MARK: - Provider
struct Provider: TimelineProvider {
    private func getDataFromFlutter() -> SimpleEntry {
        let defaults = UserDefaults(suiteName: "group.de.perfect.weddingplanner")

        let title = defaults?.string(forKey: "title") ?? ""
        let cover = defaults?.string(forKey: "cover") ?? ""
        
        let dateString = defaults?.string(forKey: "date") ?? ""
        let date = ISO8601DateFormatter().date(from: dateString) ?? Date()

        return SimpleEntry(date: date, title: title, cover: cover)
    }
    
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), title: "", cover: "")
    }
    
    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = getDataFromFlutter()
        completion(entry)
    }
    
    func getTimeline(in context: Context, completion: @escaping (Timeline<SimpleEntry>) -> ()) {
        let entry = getDataFromFlutter()
        
        print("📱 Widget loading - Title: \(entry.title), CoverPath: \(entry.cover)")
        
        let timeline = Timeline(entries: [entry], policy: .never)
        completion(timeline)
    }
}

// MARK: - View
struct CountdownWidgetEntryView: View {
    let entry: SimpleEntry
    
    var body: some View {
        ZStack {
            // Background image from local path
            if let uiImage = UIImage(contentsOfFile: entry.cover), !entry.cover.isEmpty {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .clipped()
            }

            // Overlay gradient for readability
            LinearGradient(
                gradient: Gradient(colors: [Color.white, Color.clear]),
                startPoint: .bottom,
                endPoint: .top
            )
        }
        .applyWidgetBackground()
    }
    
    private func daysRemaining(from date: Date) -> Int {
        let diff = Calendar.current.dateComponents([.day], from: Date(), to: date)
        return diff.day ?? 0
    }
}

extension View {
    @ViewBuilder
    func applyWidgetBackground() -> some View {
        if #available(iOSApplicationExtension 17.0, *) {
            self.containerBackground(for: .widget) {
                LinearGradient(
                    colors: [Color.green, Color.green],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
        } else {
            self.background(
                LinearGradient(
                    colors: [Color.green, Color.green],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        }
    }
}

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
