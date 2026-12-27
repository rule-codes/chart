import Byte
import SVG

extension Chart.Column {
    struct Labels: Sendable {
        let column: Chart.Column
    }
}

extension Chart.Column.Labels {
    func label(_ text: String, at index: Int) -> some SVG.View {
        let frame = column.frame
        return SVG.text(
            x: .quantized(Chart.rounded(frame.left + column.group * (Double(index) + 0.5))),
            y: .quantized(Chart.rounded(frame.lower + 18))
        ) {
            text
        }
        .attribute("text-anchor", "middle")
        .attribute("style", Chart.Color.soft.fill)
    }
}

extension Chart.Column.Labels: SVG.View {
    typealias Content = Never

    static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        for (index, text) in svg.column.labels.enumerated() {
            let label = svg.label(text, at: index)
            Swift.type(of: label)._render(label, into: &buffer, context: &context)
        }
    }
}
