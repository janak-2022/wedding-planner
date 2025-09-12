import WidgetKit
import SwiftUI

// MARK: - Entry
struct SimpleEntry: TimelineEntry {
    let date: Date          // Refresh time (from WidgetKit)
    let targetDate: Date    // Event target date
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
        
        // Parse event date
        let parsedDate = dateString.toLocalDate()
        
        return SimpleEntry(date: Date(), targetDate: parsedDate, title: title, cover: fileURL?.path ?? "")
    }
    
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), targetDate: Date(), title: "Event", cover: "")
    }
    
    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = getDataFromFlutter()
        completion(entry)
    }
    
    func getTimeline(in context: Context, completion: @escaping (Timeline<SimpleEntry>) -> ()) {
        let baseEntry = getDataFromFlutter()
        let currentDate = Date()
        
        var entries: [SimpleEntry] = []
        
        // Generate 60 entries (refresh every minute for 1 hour)
        for minuteOffset in 0..<60 {
            if let refreshDate = Calendar.current.date(byAdding: .second, value: minuteOffset, to: currentDate) {
                let refreshedEntry = SimpleEntry(
                    date: refreshDate,
                    targetDate: baseEntry.targetDate,
                    title: baseEntry.title,
                    cover: baseEntry.cover
                )
                entries.append(refreshedEntry)
            }
        }
        
        // Reload after 1 hour
        let reloadDate = Calendar.current.date(byAdding: .minute, value: 1, to: currentDate)!
        let timeline = Timeline(entries: entries, policy: .after(reloadDate))
        completion(timeline)
    }
}

// MARK: - View
struct CountdownWidgetEntryView: View {
    
    @Environment(\.widgetFamily) var family
    let entry: SimpleEntry
    
    var timeLeft: (value: Int, unit: String) {
        entry.date.timeRemaining(to: entry.targetDate)
    }
    
    var body: some View {
        ZStack {
            if !entry.cover.isEmpty,
               FileManager.default.fileExists(atPath: entry.cover),
               let uiImage = UIImage(contentsOfFile: entry.cover) {
                
                GeometryReader { _ in
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .clipped()
                }
            } else {
                Image("placeholder")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .clipped()
            }
            
            VStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.black.opacity(0.5),
                        Color.black.opacity(0.5),
                        Color.black.opacity(0.5),
                    ]),
                    startPoint: .bottom,
                    endPoint: .top
                )
            }
            if(entry.title.isEmpty){
                Text("No Event")
                    .font(.system(size: 36, weight: .regular, design: .rounded))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .opacity(0.5)
                    .shadow(radius: 3).padding(20)
            } else {
                switch family {
                case .systemMedium:
                    mediumView
                case .systemSmall:
                    smallView
                default:
                    Text("Not supported")
                }
            }
        }
        .edgesIgnoringSafeArea(.all)
        .widgetBackgroundClear()
    }
    
    var mediumView: some View {
        VStack() {
            Spacer()
            Spacer()
            Spacer()
            Spacer()
            Spacer()
            Spacer()
            Spacer()
            Spacer()
            if timeLeft.value == 0 {
                HStack {
                    Text("🎉")
                        .font(.system(size: 48, weight: .regular))
                        .foregroundColor(.white)
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                    Spacer()
                    Text(entry.title)
                        .font(.system(size: 22, weight: .regular))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.trailing)
                        .lineLimit(2)
                }
            } else {
                HStack {
                    Text("\(timeLeft.value)")
                        .font(.system(size: 48, weight: .regular))
                        .foregroundColor(.white)
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                    Spacer()
                    Text(entry.title)
                        .font(.system(size: 22, weight: .regular))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.trailing)
                        .lineLimit(2)
                }
            }
            
            Spacer()
            HStack{
                if timeLeft.value != 0 {
                    Text("\(timeLeft.unit) Until")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(.white)
                } else {
                    Text("It’s Time!")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(.white)
                }
                Spacer()
                Text(entry.targetDate.formattedLong)
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
            }
            Spacer()
            Spacer()
            
        }.padding(.horizontal, 20)
        
        
    }
    
    var smallView: some View {
        VStack {
            Text(entry.title)
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(.white)
                .shadow(radius: 3)
            
            Spacer()
            
            if timeLeft.value == 0 {
                Text("🎉")
                    .font(.system(size: 36, weight: .regular, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(radius: 3)
                Spacer()
                Text("It’s Time!")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
                    .shadow(radius: 3)
            } else {
                Text("\(timeLeft.value)")
                    .font(.system(size: 36, weight: .regular, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(radius: 3)
                Spacer()
                Text("\(timeLeft.unit) Until")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
                    .shadow(radius: 3)
            }
        }
        .padding()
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
    
    func timeRemaining(to futureDate: Date) -> (value: Int, unit: String) {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second], from: self, to: futureDate)
        
        func unitString(value: Int, singular: String, plural: String) -> String {
            return value == 1 ? singular : plural
        }
        
        if let years = components.year, years > 0 {
            return (years, unitString(value: years, singular: "Year", plural: "Years"))
        } else if let months = components.month, months > 0 {
            return (months, unitString(value: months, singular: "Month", plural: "Months"))
        } else if let days = components.day, days > 0 {
            return (days, unitString(value: days, singular: "Day", plural: "Days"))
        } else if let hours = components.hour, hours > 0 {
            return (hours, unitString(value: hours, singular: "Hour", plural: "Hours"))
        } else if let minutes = components.minute, minutes > 0 {
            return (minutes, unitString(value: minutes, singular: "Minute", plural: "Minutes"))
        } else if let seconds = components.second, seconds > 0 {
            return (seconds, unitString(value: seconds, singular: "Second", plural: "Seconds"))
        } else {
            return (0, "")
        }
    }
}

extension String {
    func toLocalDate() -> Date {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone.current // Treat as local time
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS"
        return formatter.date(from: self) ?? Date()
    }
}

// MARK: - Widget
struct CountdownWidget: Widget {
    let kind: String = "CountdownWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            CountdownWidgetEntryView(entry: entry)
        }
        .contentMarginsDisabled()
        .configurationDisplayName("Event Countdown")
        .description("Shows your event countdown with photo.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
