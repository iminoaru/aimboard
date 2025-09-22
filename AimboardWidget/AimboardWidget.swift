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
        .configurationDisplayName("Aimboard")
        .description("Year, Month, Week, Today at a glance")
        .supportedFamilies([.systemMedium, .systemLarge])
    }
}
