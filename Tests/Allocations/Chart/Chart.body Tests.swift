#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chart
    import Testing

    extension Allocations {
        @Test
        func `The body of an axis`() {
            var extent = Chart.Scale.Extent()
            extent.include(12)
            let axis = Chart.Axis(Chart.Scale(extent: extent, from: 0, to: 100), frame: .init(), edge: .leading)
            Self.record("Chart.Axis.body", expected: 0) { Benchmark.consume(axis.body) }
        }

        @Test
        func `The body of a bar chart`() {
            let bar = Chart.Bar(entries: [Chart.Entry("a", 3), Chart.Entry("b", 8)])
            Self.record("Chart.Bar.body", expected: 1) { Benchmark.consume(bar.body) }
        }

        @Test
        func `The body of a column chart`() {
            let column = Chart.Column(labels: ["a", "b"], series: [Chart.Series("s", [3, 8])])
            Self.record("Chart.Column.body", expected: 1) { Benchmark.consume(column.body) }
        }

        @Test
        func `The body of a line chart`() {
            let line = Chart.Line(
                labels: ["a", "b"],
                series: [Chart.Series("s", [3, 8])],
                band: Chart.Band("gap", lower: [1, 4], upper: [3, 8])
            )
            Self.record("Chart.Line.body", expected: 1) { Benchmark.consume(line.body) }
        }
    }
#endif
