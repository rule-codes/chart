public import SVG

extension Chart {
    public struct Line: Sendable, Hashable {
        public var labels: [String]
        public var series: [Chart.Series]
        public var band: Chart.Band?
        public var frame: Chart.Frame

        public init(
            labels: [String],
            series: [Chart.Series],
            band: Chart.Band? = nil,
            frame: Chart.Frame = .init()
        ) {
            self.labels = labels
            self.series = series
            self.band = band
            self.frame = frame
        }
    }
}

extension Chart.Line {
    public var scale: Chart.Scale {
        var extent = Chart.Scale.Extent()
        for series in series { extent.include(series.values) }
        if let band {
            extent.include(band.lower)
            extent.include(band.upper)
        }
        return Chart.Scale(extent: extent, from: frame.lower, to: frame.upper)
    }

    public var count: Int {
        var count = labels.count
        for series in series { count = max(count, series.values.count) }
        return count
    }

    func x(_ index: Int) -> Double {
        guard count > 1 else { return (frame.left + frame.right) / 2 }
        return frame.left + (frame.right - frame.left) * Double(index) / Double(count - 1)
    }

    func label(_ index: Int) -> String {
        labels.indices.contains(index) ? labels[index] : ""
    }
}

extension Chart.Line: SVG.View {
    public var body: some SVG.View {
        let scale = self.scale
        SVG.Document(
            svg(viewBox: .init(minX: 0, minY: 0, width: .quantized(Chart.rounded(frame.width)), height: .quantized(Chart.rounded(frame.height))))
        ) {
            Chart.Axis(scale, frame: frame, edge: .leading)
            SVG.g {
                labels.indices.map { index in
                    SVG.text(x: .quantized(Chart.rounded(x(index))), y: .quantized(Chart.rounded(frame.lower + 18))) { labels[index] }
                        .attribute("text-anchor", "middle")
                        .attribute("style", Chart.Color.soft.fill)
                }
            }
            .attribute("class", "labels")
            band.map { band in Chart.Line.Area(line: self, band: band, scale: scale) }
            series.map { series in Chart.Line.Trace(line: self, series: series, scale: scale) }
        }
        .attribute("role", "img")
        .attribute("font-size", "11")
    }
}
