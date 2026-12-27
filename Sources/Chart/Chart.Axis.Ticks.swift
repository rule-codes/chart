import Byte
import SVG

extension Chart.Axis {
    struct Ticks: Sendable {
        let axis: Chart.Axis
    }
}

extension Chart.Axis.Ticks: SVG.View {
    typealias Content = Never

    static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        let scale = svg.axis.scale
        let factor = Chart.Scale.factor(of: scale.step)
        for multiple in scale.multiples {
            let tick = Chart.Axis.Tick(axis: svg.axis, value: scale.tick(multiple, factor: factor))
            Chart.Axis.Tick._render(tick, into: &buffer, context: &context)
        }
    }
}
