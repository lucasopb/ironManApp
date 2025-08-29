import WidgetKit
import SwiftUI

struct Provider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: ConfigurationAppIntent())
    }
    
    func snapshot(for configuration: ConfigurationAppIntent, in context: Context) async -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: configuration)
    }
    
    func timeline(for configuration: ConfigurationAppIntent, in context: Context) async -> Timeline<SimpleEntry> {
        var entries: [SimpleEntry] = []
        
        // Generate a timeline consisting of five entries an hour apart, starting from the current date.
        let currentDate = Date()
        for hourOffset in 0 ..< 5 {
            let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate)!
            let entry = SimpleEntry(date: entryDate, configuration: configuration)
            entries.append(entry)
        }
        
        return Timeline(entries: entries, policy: .atEnd)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let configuration: ConfigurationAppIntent
}

struct IronWidgetEntryView: View {
    @Environment(\.widgetFamily) var family
    var entry: Provider.Entry

    var ironmanText: String {
        switch entry.configuration.ironmanType ?? .full {
        case .half:
            return "You are Half Ironman"
        case .future:
            return "You are Future Ironman"
        case .full:
            return "You are an Ironman"
        }
    }

    var body: some View {
        switch family {
        case .systemSmall:
            ZStack {
                ContainerRelativeShape()
                    .fill(.black.gradient)

                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Image(systemName: "figure.pool.swim")
                        Image(systemName: "figure.outdoor.cycle")
                        Image(systemName: "figure.run")
                    }
                    .font(.title3)
                    .foregroundStyle(.white)

                    Text(ironmanText) // ✅ agora respeita a escolha
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.leading)
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                .padding(12)
            }

        case .accessoryRectangular:
            VStack(alignment: .leading) {
                Text(ironmanText) // ✅ antes estava fixo
                    .font(.headline)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                HStack {
                    Image(systemName: "figure.pool.swim")
                    Image(systemName: "figure.outdoor.cycle")
                    Image(systemName: "figure.run")
                }
                Text("8H36M23S")
            }

        default:
            Text("Unsupported")
        }
    }
}

struct IronWidget: Widget {
    let kind: String = "IronWidget"
    
    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: ConfigurationAppIntent.self, provider: Provider()) { entry in
            IronWidgetEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Ironman Badge")
        .description("Your Ironman Widget.")
        .supportedFamilies([.accessoryInline, .systemSmall, .accessoryRectangular])
    }
}

extension ConfigurationAppIntent {
    fileprivate static var half: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.ironmanType = .half
        return intent
    }
    
    fileprivate static var future: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.ironmanType = .future
        return intent
    }
    
    fileprivate static var full: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.ironmanType = .full
        return intent
    }
}


#Preview(as: .systemSmall) {
    IronWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .half)
}

#Preview(as: .systemSmall) {
    IronWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .future)
}

#Preview(as: .systemSmall) {
    IronWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .full)
}

#Preview(as: .accessoryRectangular) {
    IronWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .future)
}

#Preview(as: .accessoryRectangular) {
    IronWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .half)
}

#Preview(as: .accessoryRectangular) {
    IronWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .full)
}
