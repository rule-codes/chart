import SVG

extension Chart.Bar {
    struct Row: Sendable {
        let bar: Chart.Bar
        let index: Int
        let scale: Chart.Scale
    }
}

extension Chart.Bar.Row: SVG.View {
    var body: some SVG.View {
        let entry = bar.entries[index]
        let start = scale(min(entry.value, 0))
        let end = scale(max(entry.value, 0))
        let top = bar.y(index)
        let height = bar.row * 0.7
        let middle = top + height / 2 + 4
        SVG.g {
            SVG.text(x: .quantized(Chart.rounded(bar.frame.left - 6)), y: .quantized(Chart.rounded(middle))) { entry.label }
                .attribute("text-anchor", "end")
                .attribute("style", Chart.Color.ink.fill)
            SVG.rect(
                x: .quantized(Chart.rounded(start)),
                y: .quantized(Chart.rounded(top)),
                width: .quantized(Chart.rounded(end - start)),
                height: .quantized(Chart.rounded(height))
            ) {
                SVG.title("\(entry.label): \(Chart.Scale.text(entry.value))")
            }
            .attribute("style", bar.color.fill)
            SVG.text(x: .quantized(Chart.rounded(end + 4)), y: .quantized(Chart.rounded(middle))) { Chart.Scale.text(entry.value) }
                .attribute("class", "value")
                .attribute("style", Chart.Color.soft.fill)
        }
        .attribute("class", "entry")
    }
}
