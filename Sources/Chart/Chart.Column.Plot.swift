import Byte
import SVG

extension Chart.Column {
    struct Plot: Sendable {
        let column: Chart.Column
        let scale: Chart.Scale
    }
}

extension Chart.Column.Plot: SVG.View {
    typealias Content = Never

    static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        let axis = Chart.Axis(svg.scale, frame: svg.column.frame, edge: .leading)
        Chart.Axis._render(axis, into: &buffer, context: &context)
        let labels = SVG.g { Chart.Column.Labels(column: svg.column) }.attribute("class", "labels")
        Swift.type(of: labels)._render(labels, into: &buffer, context: &context)
        for (position, series) in svg.column.series.enumerated() {
            let run = Chart.Column.Run(column: svg.column, series: series, position: position, scale: svg.scale)
            Chart.Column.Run._render(run, into: &buffer, context: &context)
        }
    }
}
