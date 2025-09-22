import AppIntents

struct AimboardWidgetConfig: WidgetConfigurationIntent {
    static var title: LocalizedStringResource { "Aimboard Configuration" }
    static var description: IntentDescription { IntentDescription("Set texts for Year, Month, Week, Today.") }

    @Parameter(title: "Year", default: "")
    var year: String

    @Parameter(title: "Month", default: "")
    var month: String

    @Parameter(title: "Week", default: "")
    var week: String

    @Parameter(title: "Today", default: "")
    var today: String

    @Parameter(title: "Left items visible", default: 5)
    var leftVisibleLimit: Int


    static var parameterSummary: some ParameterSummary {
        Summary("Year: \(\.$year), Month: \(\.$month), Week: \(\.$week), Today: \(\.$today), Left: \(\.$leftVisibleLimit)")
    }
}


