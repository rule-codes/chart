public import SVG

extension Chart {
    public struct Column: Sendable, Hashable {
        public var labels: [String]
        public var series: [Chart.Series]
        public var frame: Chart.Frame

        public init(labels: [String], series: [Chart.Series], frame: Chart.Frame = .init()) {
            self.labels = labels
            self.series = series
            self.frame = frame
        }
    }
}

extension Chart.Column {
    public var scale: Chart.Scale {
        var extent = Chart.Scale.Extent()
        for series in series { extent.include(series.values) }
        return Chart.Scale(extent: extent, from: frame.lower, to: frame.upper)
    }

    public var count: Int {
        var count = labels.count
        for series in series { count = max(count, series.values.count) }
        return count
    }

    public var group: Double {
        (frame.right - frame.left) / Double(max(1, count))
    }

    public var width: Double {
        group * 0.8 / Double(max(1, series.count))
    }

    func x(group index: Int, series position: Int) -> Double {
        frame.left + group * Double(index) + group * 0.1 + width * Double(position)
    }

    func label(_ index: Int) -> String {
        labels.indices.contains(index) ? labels[index] : ""
    }
}

extension Chart.Column: SVG.View {
    public var body: some SVG.View {
        let scale = self.scale
        SVG.Document(
            svg(viewBox: .init(minX: 0, minY: 0, width: .quantized(Chart.rounded(frame.width)), height: .quantized(Chart.rounded(frame.height))))
        ) {
            Chart.Axis(scale, frame: frame, edge: .leading)
            SVG.g {
                labels.indices.map { index in
                    SVG.text(x: .quantized(Chart.rounded(frame.left + group * (Double(index) + 0.5))), y: .quantized(Chart.rounded(frame.lower + 18))) {
                        labels[index]
                    }
                    .attribute("text-anchor", "middle")
                    .attribute("style", Chart.Color.soft.fill)
                }
            }
            .attribute("class", "labels")
            series.indices.map { position in
                Chart.Column.Run(column: self, position: position, scale: scale)
            }
        }
        .attribute("role", "img")
        .attribute("font-size", "11")
    }
}
