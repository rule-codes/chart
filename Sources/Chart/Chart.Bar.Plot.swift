import Byte
import SVG

extension Chart.Bar {
    struct Plot: Sendable {
        let bar: Chart.Bar
        let scale: Chart.Scale
    }
}

extension Chart.Bar.Plot: SVG.View {
    var body: Never { fatalError("A plot renders its parts directly.") }

    static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        let axis = Chart.Axis(svg.scale, frame: svg.bar.frame, edge: .bottom)
        Chart.Axis._render(axis, into: &buffer, context: &context)
        for index in svg.bar.entries.indices {
            let row = Chart.Bar.Row(bar: svg.bar, index: index, scale: svg.scale)
            Chart.Bar.Row._render(row, into: &buffer, context: &context)
        }
    }
}
