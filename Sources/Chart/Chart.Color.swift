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
    public var reference: String {
        switch self {
        case .ink: "var(--ink, currentColor)"
        case .soft: "var(--soft, currentColor)"
        case .faint: "var(--faint, currentColor)"
        case .line: "var(--line, currentColor)"
        case .accent: "var(--accent, currentColor)"
        case .ok: "var(--ok, currentColor)"
        case .warn: "var(--warn, currentColor)"
        }
    }
}

extension Chart.Color {
    public var fill: String { "fill:\(reference)" }

    public var stroke: String { "stroke:\(reference)" }
}
