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
        
        let containerURL = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.de.perfect.weddingplanner")
        let fileURL = containerURL?.appendingPathComponent(cover)
        
        let dateString = defaults?.string(forKey: "date") ?? ""
        print("📅 Got raw date string from Flutter: \(dateString)")
        
        // ✅ Parse into Date (fallback to `Date()` if parsing fails)
        let parsedDate = dateString.asISODate ?? Date()
        
        return SimpleEntry(date: parsedDate, title: title, cover: fileURL?.path ?? "")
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
        
        print("📱 Widget loading - Title: \(entry.title), CoverPath: \(entry.cover) , date \(entry.date)")
        
        let timeline = Timeline(entries: [entry], policy: .never)
        completion(timeline)
    }
}

// MARK: - View
struct CountdownWidgetEntryView: View {
    let entry: SimpleEntry
    
    var daysLeft: Int {
        Date().daysRemaining(to: entry.date)
    }
    
    var body: some View {
        ZStack {
            // Background image
            if !entry.cover.isEmpty,
               FileManager.default.fileExists(atPath: entry.cover),
               let uiImage = UIImage(contentsOfFile: entry.cover) {
                
                GeometryReader { geometry in
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        
                }
            }
            
            // Gradient overlay (fade to black at bottom)
            VStack {
                Spacer()
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.black.opacity(0.7),
                        Color.clear
                    ]),
                    startPoint: .bottom,
                    endPoint: .top
                )
                .frame(height: 120)
            }
            
            // Content (bottom-aligned)
            VStack {
                Spacer()
                
                HStack(alignment: .center, spacing: 20) {
                    // Left side - countdown
                    VStack(alignment: .leading, spacing: 6) {
                        Text("\(daysLeft)")
                            .font(.system(size: 48, weight: .regular))
                            .foregroundColor(.white)
                            .minimumScaleFactor(0.5)
                            .lineLimit(1)
                        
                        Text("Days Until")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundColor(.white)
                    }
                    
                    Spacer()
                    
                    // Right side - event details
                    VStack(alignment: .trailing, spacing: 6) {
                        Text(entry.title)
                            .font(.system(size: 22, weight: .regular))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.trailing)
                            .lineLimit(2)
                        
                        Text(entry.date.formattedLong)
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(.white)
                    }
                }
                .padding(20)
            }
        }
        .edgesIgnoringSafeArea(.all)
        .widgetBackgroundClear()
    }
}

// MARK: - Extensions
extension View {
    @ViewBuilder
    func widgetBackgroundClear() -> some View {
        if #available(iOSApplicationExtension 17.0, *) {
            self.containerBackground(.clear, for: .widget).padding(0)
        } else {
            self.background(Color.clear)
        }
    }
}


extension Date {
    var formattedLong: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d, yyyy"
        return formatter.string(from: self)
    }
    
    func daysRemaining(to futureDate: Date) -> Int {
        let calendar = Calendar.current
        let startOfToday = calendar.startOfDay(for: Date())
        let startOfFuture = calendar.startOfDay(for: futureDate)
        
        let components = calendar.dateComponents([.day], from: startOfToday, to: startOfFuture)
        return components.day ?? 0
    }
}



extension String {
    /// Convert ISO string ("yyyy-MM-dd'T'HH:mm:ssZ" or with milliseconds) to Date
    var asISODate: Date? {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        
        // Try with milliseconds first
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        if let date = formatter.date(from: self) {
            return date
        }
        
        // Fallback without milliseconds
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
        return formatter.date(from: self)
    }
}

// MARK: - Widget
struct CountdownWidget: Widget {
    let kind: String = "CountdownWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            CountdownWidgetEntryView(entry: entry)
        }
        .contentMarginsDisabled() // Here
        .configurationDisplayName("Camping Countdown")
        .description("Shows your camping countdown with photo.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
