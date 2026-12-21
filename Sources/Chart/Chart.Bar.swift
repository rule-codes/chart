public import SVG

extension Chart {
    public struct Bar: Sendable, Hashable {
        public var entries: [Chart.Entry]
        public var color: Chart.Color
        public var frame: Chart.Frame

        public init(
            entries: [Chart.Entry],
            color: Chart.Color = .accent,
            frame: Chart.Frame = .init(leading: 120)
        ) {
            self.entries = entries
            self.color = color
            self.frame = frame
        }
    }
}

extension Chart.Bar {
    public var scale: Chart.Scale {
        var extent = Chart.Scale.Extent()
        for entry in entries { extent.include(entry.value) }
        return Chart.Scale(extent: extent, from: frame.left, to: frame.right - 40)
    }

    public var row: Double {
        (frame.lower - frame.upper) / Double(max(1, entries.count))
    }

    func y(_ index: Int) -> Double {
        frame.upper + row * Double(index) + row * 0.15
    }
}

extension Chart.Bar: SVG.View {
    public var body: some SVG.View {
        SVG.Document(
            svg(viewBox: .init(minX: 0, minY: 0, width: .quantized(Chart.rounded(frame.width)), height: .quantized(Chart.rounded(frame.height))))
        ) {
            Chart.Bar.Plot(bar: self, scale: self.scale)
        }
        .attribute("role", "img")
        .attribute("font-size", "11")
    }
}
