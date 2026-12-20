extension Chart {
    public struct Frame: Sendable, Hashable {
        public var width: Double
        public var height: Double
        public var top: Double
        public var trailing: Double
        public var bottom: Double
        public var leading: Double

        public init(
            width: Double = 640,
            height: Double = 240,
            top: Double = 12,
            trailing: Double = 16,
            bottom: Double = 28,
            leading: Double = 48
        ) {
            self.width = width
            self.height = height
            self.top = top
            self.trailing = trailing
            self.bottom = bottom
            self.leading = leading
        }
    }
}

extension Chart.Frame {
    public var left: Double { leading }

    public var right: Double { max(leading, width - trailing) }

    public var upper: Double { top }

    public var lower: Double { max(top, height - bottom) }
}
