import Byte
import SVG

extension Chart.Column {
    struct Labels: Sendable {
        let column: Chart.Column
    }
}

extension Chart.Column.Labels {
    func label(_ index: Int) -> some SVG.View {
        let frame = column.frame
        return SVG.text(
            x: .quantized(Chart.rounded(frame.left + column.group * (Double(index) + 0.5))),
            y: .quantized(Chart.rounded(frame.lower + 18))
        ) {
            column.labels[index]
        }
        .attribute("text-anchor", "middle")
        .attribute("style", Chart.Color.soft.fill)
    }
}

extension Chart.Column.Labels: SVG.View {
    var body: Never { fatalError("Labels render their labels directly.") }

    static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        for index in svg.column.labels.indices {
            let label = svg.label(index)
            Swift.type(of: label)._render(label, into: &buffer, context: &context)
        }
    }
}
