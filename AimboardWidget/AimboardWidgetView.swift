import WidgetKit
import SwiftUI

struct AimboardWidgetView: View {
    var entry: AimboardEntry

    var body: some View {
        GeometryReader { geo in
            grid
                .padding(0)
                .frame(width: geo.size.width, height: geo.size.height, alignment: .center)
        }
    }

    private var grid: some View {
        let y = entry.config.year
        let m = entry.config.month
        let w = entry.config.week
        let t = entry.config.today
        return GeometryReader { g in
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    cell(title: "Year", value: y, style: .secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    separatorVerticalTop
                    cell(title: "Month", value: m, style: .secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .frame(height: g.size.height * 0.45, alignment: .topLeading)

                separatorHorizontal

                HStack(spacing: 8) {
                    cell(title: "Week", value: w, style: .secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    separatorVerticalBottom
                    todayCell(title: "Today", value: t)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .frame(height: g.size.height * 0.55, alignment: .topLeading)
            }
        }
    }

    private enum CellStyle { case secondary, primary }

    private func cell(title: String, value: String, style: CellStyle = .secondary) -> some View {
        let items = splitItems(from: value)
        return VStack(alignment: .leading, spacing: 4) {
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(title.uppercased())
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)
                    .widgetAccentable()
                Spacer(minLength: 0)
                if let badge = countdownBadge(for: title) {
                    Text(badge)
                        .font(.caption)
                        .foregroundStyle(.primary.opacity(0.9))
                        .padding(.trailing, 2)
                }
            }
            .padding(.bottom, 8)
            if items.isEmpty {
                Text("—")
                    .font(.callout)
                    .foregroundStyle(.primary.opacity(0.9))
            } else {
                let limit = max(1, entry.config.leftVisibleLimit)
                let visible = Array(items.prefix(limit))
                let extra = max(0, items.count - limit)
                VStack(alignment: .leading, spacing: 1.5) {
                    ForEach(visible.indices, id: \.self) { idx in
                        HStack(alignment: .firstTextBaseline, spacing: 4) {
                            Text("•")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text(items[idx])
                                .font(.callout)
                                .foregroundStyle(.primary)
                                .lineLimit(2)
                                .fixedSize(horizontal: false, vertical: true)
                                .multilineTextAlignment(.leading)
                        }
                    }
                    if extra > 0 {
                        Text("+\(extra)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .padding(6)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private func todayCell(title: String, value: String) -> some View {
        let items = splitItems(from: value)
        return VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(title.uppercased())
                    .font(.headline)
                    .fontWeight(.bold)
                    .widgetAccentable()
                    .foregroundStyle(.primary)
                Spacer(minLength: 0)
                if let badge = countdownBadge(for: title) {
                    Text(badge)
                        .font(.caption)
                        .foregroundStyle(.primary.opacity(0.9))
                        .padding(.trailing, 2)
                }
            }
            .padding(.bottom, 8)
            if items.isEmpty {
                Text("—")
                    .font(.callout)
                    .foregroundStyle(.primary.opacity(0.9))
            } else {
                let limit = 6
                let visible = Array(items.prefix(limit))
                let extra = max(0, items.count - limit)
                VStack(alignment: .leading, spacing: 3) {
                    ForEach(visible.indices, id: \.self) { idx in
                        HStack(alignment: .firstTextBaseline, spacing: 6) {
                            Text("•")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text(items[idx])
                                .font(.callout)
                                .foregroundStyle(.primary)
                                .lineLimit(2)
                                .fixedSize(horizontal: false, vertical: true)
                                .multilineTextAlignment(.leading)
                        }
                    }
                    if extra > 0 {
                        Text("+\(extra)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .padding(6)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    // Separators
    private var separatorVerticalTop: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.20))
            .frame(width: 1)
            .padding(.top, 4)
            .padding(.bottom, 4)
    }

    private var separatorVerticalBottom: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.20))
            .frame(width: 1)
            .padding(.top, 4)
            .padding(.bottom, 20)
    }

    private var separatorHorizontal: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.16))
            .frame(height: 1)
            .padding(.vertical, 2)
    }

    private func splitItems(from text: String) -> [String] {
        let normalized = text
            .replacingOccurrences(of: "\r\n", with: "\n")
            .replacingOccurrences(of: "\r", with: "\n")
        let byNewline = normalized.components(separatedBy: "\n")
        let separators = CharacterSet(charactersIn: ",;")
        let parts = byNewline.flatMap { line in line.components(separatedBy: separators) }
        return parts
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
    }

}

// MARK: - Countdown helpers
extension AimboardWidgetView {
    private func countdownBadge(for title: String) -> String? {
        switch title.lowercased() {
        case "today":
            let hours = hoursRemainingInToday(reference: entry.date)
            return "\(hours) hrs"
        case "week":
            let hours = hoursRemainingInWeek(reference: entry.date)
            return "\(hours) hrs"
        case "month":
            let days = daysRemainingInMonth(reference: entry.date)
            return "\(days) days"
        case "year":
            let days = daysRemainingInYear(reference: entry.date)
            return "\(days) days"
        default:
            return nil
        }
    }

    private func hoursRemainingInToday(reference: Date) -> Int {
        let cal = Calendar.current
        let start = cal.startOfDay(for: reference)
        let end = cal.date(byAdding: DateComponents(day: 1), to: start) ?? reference
        let diff = max(0, end.timeIntervalSince(reference))
        return Int(ceil(diff / 3600))
    }

    private func hoursRemainingInWeek(reference: Date) -> Int {
        let cal = Calendar.current
        let weekOfYear = cal.component(.weekOfYear, from: reference)
        let yearForWeek = cal.component(.yearForWeekOfYear, from: reference)
        var comps = DateComponents()
        comps.weekOfYear = weekOfYear + 1
        comps.yearForWeekOfYear = yearForWeek
        comps.weekday = cal.firstWeekday
        let startNextWeek = cal.date(from: comps) ?? reference.addingTimeInterval(7*24*3600)
        let diff = max(0, startNextWeek.timeIntervalSince(reference))
        return Int(ceil(diff / 3600))
    }

    private func daysRemainingInMonth(reference: Date) -> Int {
        let cal = Calendar.current
        guard let range = cal.range(of: .day, in: .month, for: reference) else { return 0 }
        let day = cal.component(.day, from: reference)
        return max(0, range.count - day)
    }

    private func daysRemainingInYear(reference: Date) -> Int {
        let cal = Calendar.current
        let dayOfYear = cal.ordinality(of: .day, in: .year, for: reference) ?? 0
        let isLeap = cal.range(of: .day, in: .year, for: reference)?.count == 366
        let total = isLeap ? 366 : 365
        return max(0, total - dayOfYear)
    }
}


