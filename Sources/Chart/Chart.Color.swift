extension Chart {
    public enum Color: String, Sendable, Hashable, CaseIterable {
        case ink
        case soft
        case faint
        case line
        case accent
        case ok
        case warn
    }
}

extension Chart.Color {
    public var reference: String { "var(--\(rawValue), currentColor)" }
}

extension Chart.Color {
    public var fill: String { "fill:\(reference)" }

    public var stroke: String { "stroke:\(reference)" }
}
