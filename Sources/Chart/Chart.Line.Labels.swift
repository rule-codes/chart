import Byte
import SVG

extension Chart.Line {
    struct Labels: Sendable {
        let line: Chart.Line
    }
}

extension Chart.Line.Labels {
    func label(_ text: String, at index: Int) -> some SVG.View {
        SVG.text(x: .quantized(Chart.rounded(line.x(index))), y: .quantized(Chart.rounded(line.frame.lower + 18))) {
            text
        }
        .attribute("text-anchor", "middle")
        .attribute("style", Chart.Color.soft.fill)
    }
}

extension Chart.Line.Labels: SVG.View {
    typealias Content = Never

    static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        for (index, text) in svg.line.labels.enumerated() {
            let label = svg.label(text, at: index)
            Swift.type(of: label)._render(label, into: &buffer, context: &context)
        }
    }
}
