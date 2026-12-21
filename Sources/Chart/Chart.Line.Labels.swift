import Byte
import SVG

extension Chart.Line {
    struct Labels: Sendable {
        let line: Chart.Line
    }
}

extension Chart.Line.Labels {
    func label(_ index: Int) -> some SVG.View {
        SVG.text(x: .quantized(Chart.rounded(line.x(index))), y: .quantized(Chart.rounded(line.frame.lower + 18))) {
            line.labels[index]
        }
        .attribute("text-anchor", "middle")
        .attribute("style", Chart.Color.soft.fill)
    }
}

extension Chart.Line.Labels: SVG.View {
    var body: Never { fatalError("Labels render their labels directly.") }

    static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        for index in svg.line.labels.indices {
            let label = svg.label(index)
            Swift.type(of: label)._render(label, into: &buffer, context: &context)
        }
    }
}
