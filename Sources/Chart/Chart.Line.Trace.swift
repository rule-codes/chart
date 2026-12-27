import SVG

extension Chart.Line {
    struct Trace: Sendable {
        let line: Chart.Line
        let series: Chart.Series
        let scale: Chart.Scale
    }
}

extension Chart.Line.Trace: SVG.View {
    var body: some SVG.View {
        SVG.g {
            SVG.polyline(
                coordinates: series.values.enumerated().map { index, value in
                    (.quantized(Chart.rounded(line.x(index))), .quantized(Chart.rounded(scale(value))))
                }
            ) {
                SVG.title(series.label)
            }
            .attribute("style", series.color.stroke + ";stroke-width:2;fill:none")
            series.values.enumerated().map { index, value in
                SVG.circle(cx: .quantized(Chart.rounded(line.x(index))), cy: .quantized(Chart.rounded(scale(value))), r: 3) {
                    SVG.title("\(series.label), \(line.label(index)): \(Chart.Scale.text(value))")
                }
                .attribute("style", series.color.fill)
            }
        }
        .attribute("class", "series")
    }
}
