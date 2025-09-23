//
//  AimBoardWidget.swift
//  AimBoardWidget
//
//  Created by Sarthak Gaud on 22/09/25.
//

import WidgetKit
import SwiftUI
import AppIntents

struct AimboardWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: "AimboardWidget", intent: AimboardWidgetConfig.self, provider: Provider()) { entry in
            AimboardWidgetView(entry: entry)
                .containerBackground(.regularMaterial, for: .widget)
        }
        .configurationDisplayName("AimBoard")
        .description("Add your aims, separated by commas.")
        .supportedFamilies([.systemLarge])
    }
}
