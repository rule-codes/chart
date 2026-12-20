extension Chart {
    public struct Band: Sendable, Hashable {
        public var label: String
        public var lower: [Double]
        public var upper: [Double]
        public var color: Chart.Color

        public init(_ label: String, lower: [Double], upper: [Double], color: Chart.Color = .faint) {
            self.label = label
            self.lower = lower
            self.upper = upper
            self.color = color
        }
    }
}
