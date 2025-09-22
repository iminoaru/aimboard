import WidgetKit
import SwiftUI
import AppIntents

struct AimboardEntry: TimelineEntry {
    let date: Date
    let config: AimboardWidgetConfig
}

struct Provider: AppIntentTimelineProvider {
    typealias Intent = AimboardWidgetConfig

    func placeholder(in context: Context) -> AimboardEntry {
        AimboardEntry(date: Date(), config: AimboardWidgetConfig())
    }

    func snapshot(for configuration: AimboardWidgetConfig, in context: Context) async -> AimboardEntry {
        AimboardEntry(date: Date(), config: configuration)
    }

    func timeline(for configuration: AimboardWidgetConfig, in context: Context) async -> Timeline<AimboardEntry> {
        let now = Date()
        let entry = AimboardEntry(date: now, config: configuration)

        // Refresh at the next top-of-hour so countdown labels stay current
        let calendar = Calendar.current
        var comps = calendar.dateComponents([.year, .month, .day, .hour], from: now)
        comps.hour = (comps.hour ?? 0) + 1
        comps.minute = 0
        comps.second = 0
        let nextHour = calendar.date(from: comps) ?? now.addingTimeInterval(3600)

        return Timeline(entries: [entry], policy: .after(nextHour))
    }
}


