import SVG

extension Chart.Axis {
    struct Tick: Sendable {
        let axis: Chart.Axis
        let value: Double
    }
}

extension Chart.Axis.Tick: SVG.View {
    var body: some SVG.View {
        let position = axis.scale(value)
        let frame = axis.frame
        let color: Chart.Color = value == 0 ? .soft : .line
        switch axis.edge {
        case .leading:
            SVG.line(
                x1: .quantized(Chart.rounded(frame.left)),
                y1: .quantized(Chart.rounded(position)),
                x2: .quantized(Chart.rounded(frame.right)),
                y2: .quantized(Chart.rounded(position))
            )
            .attribute("style", color.stroke)
            SVG.text(x: .quantized(Chart.rounded(frame.left - 6)), y: .quantized(Chart.rounded(position + 4))) {
                Chart.Scale.text(value)
            }
            .attribute("text-anchor", "end")
            .attribute("style", Chart.Color.soft.fill)

        case .bottom:
            SVG.line(
                x1: .quantized(Chart.rounded(position)),
                y1: .quantized(Chart.rounded(frame.upper)),
                x2: .quantized(Chart.rounded(position)),
                y2: .quantized(Chart.rounded(frame.lower))
            )
            .attribute("style", color.stroke)
            SVG.text(x: .quantized(Chart.rounded(position)), y: .quantized(Chart.rounded(frame.lower + 16))) {
                Chart.Scale.text(value)
            }
            .attribute("text-anchor", "middle")
            .attribute("style", Chart.Color.soft.fill)
        }
    }
}
