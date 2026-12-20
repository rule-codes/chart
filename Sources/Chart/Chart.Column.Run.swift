import SVG

extension Chart.Column {
    struct Run: Sendable {
        let column: Chart.Column
        let position: Int
        let scale: Chart.Scale
    }
}

extension Chart.Column.Run: SVG.View {
    var body: some SVG.View {
        let series = column.series[position]
        SVG.g {
            series.values.indices.map { index in
                let value = series.values[index]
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
