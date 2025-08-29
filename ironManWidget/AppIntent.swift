//
//  AppIntent.swift
//  IronManWidget
//
//  Created by Gustavo Da Nóbrega Brandão on 23/08/25.
//

import WidgetKit
import AppIntents

enum IronmanType: String, AppEnum {
    case half = "half Ironman"
    case future = "Future Ironman"
    case full = "Ironman"

    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Ironman type"

    static var caseDisplayRepresentations: [IronmanType: DisplayRepresentation] = [
        .half: "half Ironman",
        .future: "Future Ironman",
        .full: "Ironman"
    ]
}

struct ConfigurationAppIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource = "Widget Configuration"
    static var description = IntentDescription("Choose ironman type to display")

    @Parameter(title: "Type")
    var ironmanType: IronmanType?
}
