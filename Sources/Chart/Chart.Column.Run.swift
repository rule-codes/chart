import SVG

extension Chart.Column {
    struct Run: Sendable {
        let column: Chart.Column
        let series: Chart.Series
        let position: Int
        let scale: Chart.Scale
    }
}

extension Chart.Column.Run: SVG.View {
    var body: some SVG.View {
        SVG.g {
            series.values.enumerated().map { index, value in
                let top = scale(max(value, 0))
                let bottom = scale(min(value, 0))
                return SVG.rect(
                    x: .quantized(Chart.rounded(column.x(group: index, series: position))),
                    y: .quantized(Chart.rounded(top)),
                    width: .quantized(Chart.rounded(column.width)),
                    height: .quantized(Chart.rounded(bottom - top))
                ) {
                    SVG.title("\(series.label), \(column.label(index)): \(Chart.Scale.text(value))")
                }
                .attribute("style", series.color.fill)
            }
        }
        .attribute("class", "series")
    }
}
