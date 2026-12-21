public import SVG

extension Chart {
    public struct Axis: Sendable, Hashable {
        public var scale: Chart.Scale
        public var frame: Chart.Frame
        public var edge: Edge

        public init(_ scale: Chart.Scale, frame: Chart.Frame, edge: Edge) {
            self.scale = scale
            self.frame = frame
            self.edge = edge
        }
    }
}

extension Chart.Axis: SVG.View {
    public var body: some SVG.View {
        SVG.g {
            Chart.Axis.Ticks(axis: self)
        }
        .attribute("class", "axis")
    }
}
