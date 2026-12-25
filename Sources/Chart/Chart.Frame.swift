import Product_Macro

extension Chart {
    @Memberwise
    public struct Frame: Sendable, Hashable {
        public var width: Double = 640
        public var height: Double = 240
        public var top: Double = 12
        public var trailing: Double = 16
        public var bottom: Double = 28
        public var leading: Double = 48
    }
}

extension Chart.Frame {
    public var left: Double { leading }

    public var right: Double { max(leading, width - trailing) }

    public var upper: Double { top }

    public var lower: Double { max(top, height - bottom) }
}
