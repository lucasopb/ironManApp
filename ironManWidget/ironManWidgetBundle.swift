//
//  ironManWidgetBundle.swift
//  ironManWidget
//
//  Created by Lucas Oliveira De Paiva Bezerra on 29/08/25.
//

import WidgetKit
import SwiftUI

@main
struct ironManWidgetBundle: WidgetBundle {
    var body: some Widget {
        IronWidget()
        ironManWidgetControl()
        ironManWidgetLiveActivity()
    }
}
