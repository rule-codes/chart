extension Chart {
    public struct Series: Sendable, Hashable {
        public var label: String
        public var values: [Double]
        public var color: Chart.Color

        public init(_ label: String, _ values: [Double], color: Chart.Color = .accent) {
            self.label = label
            self.values = values
            self.color = color
        }
    }
}
