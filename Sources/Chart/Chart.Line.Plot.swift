import Byte
import SVG

extension Chart.Line {
    struct Plot: Sendable {
        let line: Chart.Line
        let scale: Chart.Scale
    }
}

extension Chart.Line.Plot: SVG.View {
    var body: Never { fatalError("A plot renders its parts directly.") }

    static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        let axis = Chart.Axis(svg.scale, frame: svg.line.frame, edge: .leading)
        Chart.Axis._render(axis, into: &buffer, context: &context)
        let labels = SVG.g { Chart.Line.Labels(line: svg.line) }.attribute("class", "labels")
        Swift.type(of: labels)._render(labels, into: &buffer, context: &context)
        if let band = svg.line.band {
            let area = Chart.Line.Area(line: svg.line, band: band, scale: svg.scale)
            Chart.Line.Area._render(area, into: &buffer, context: &context)
        }
        for series in svg.line.series {
            let trace = Chart.Line.Trace(line: svg.line, series: series, scale: svg.scale)
            Chart.Line.Trace._render(trace, into: &buffer, context: &context)
        }
    }
}
