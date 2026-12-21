import Byte
import SVG

extension Chart.Axis {
    struct Ticks: Sendable {
        let axis: Chart.Axis
    }
}

extension Chart.Axis.Ticks: SVG.View {
    var body: Never { fatalError("Ticks render their ticks directly.") }

    static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        let scale = svg.axis.scale
        let digits = Chart.Scale.digits(of: scale.step)
        for index in 0..<scale.tickCount {
            let tick = Chart.Axis.Tick(axis: svg.axis, value: scale.tick(index, digits: digits))
            Chart.Axis.Tick._render(tick, into: &buffer, context: &context)
        }
    }
}
