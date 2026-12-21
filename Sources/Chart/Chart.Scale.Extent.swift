extension Chart.Scale {
    public struct Extent: Sendable, Hashable {
        public private(set) var least: Double = 0
        public private(set) var most: Double = 0

        public init() {}
    }
}

extension Chart.Scale.Extent {
    public mutating func include(_ values: [Double]) {
        for value in values { include(value) }
    }

    public mutating func include(_ value: Double) {
        guard value.isFinite else { return }
        least = Swift.min(least, value)
        most = Swift.max(most, value)
    }
}
