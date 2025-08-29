//
//  ironManWidgetLiveActivity.swift
//  ironManWidget
//
//  Created by Lucas Oliveira De Paiva Bezerra on 29/08/25.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct ironManWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct ironManWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: ironManWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension ironManWidgetAttributes {
    fileprivate static var preview: ironManWidgetAttributes {
        ironManWidgetAttributes(name: "World")
    }
}

extension ironManWidgetAttributes.ContentState {
    fileprivate static var smiley: ironManWidgetAttributes.ContentState {
        ironManWidgetAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: ironManWidgetAttributes.ContentState {
         ironManWidgetAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: ironManWidgetAttributes.preview) {
   ironManWidgetLiveActivity()
} contentStates: {
    ironManWidgetAttributes.ContentState.smiley
    ironManWidgetAttributes.ContentState.starEyes
}
