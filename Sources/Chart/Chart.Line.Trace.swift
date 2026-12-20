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
                coordinates: series.values.indices.map { index in
                    (.quantized(Chart.rounded(line.x(index))), .quantized(Chart.rounded(scale(series.values[index]))))
                }
            ) {
                SVG.title(series.label)
            }
            .attribute("style", series.color.stroke + ";stroke-width:2;fill:none")
            series.values.indices.map { index in
                SVG.circle(cx: .quantized(Chart.rounded(line.x(index))), cy: .quantized(Chart.rounded(scale(series.values[index]))), r: 3) {
                    SVG.title("\(series.label), \(line.label(index)): \(Chart.Scale.text(series.values[index]))")
                }
                .attribute("style", series.color.fill)
            }
        }
        .attribute("class", "series")
    }
}
