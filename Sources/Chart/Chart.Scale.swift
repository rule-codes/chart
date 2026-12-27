import Formatter

extension Chart {
    public struct Scale: Sendable, Hashable {
        public let lower: Double
        public let upper: Double
        public let step: Double
        public let start: Double
        public let end: Double

        public init(extent: Extent, from start: Double, to end: Double) {
            let least = extent.least
            let most = extent.most
            let step = Self.step(from: least, to: most, ticks: 5)
            let greatest = Double.greatestFiniteMagnitude
            self.lower = Swift.max((least / step).rounded(.down) * step, -greatest)
            self.upper = Swift.min(Swift.max(self.lower + step, (most / step).rounded(.up) * step), greatest)
            self.step = step
            self.start = start
            self.end = end
        }
    }
}

extension Chart.Scale {
    public func callAsFunction(_ value: Double) -> Double {
        let span = upper - lower
        let share = span.isFinite ? (value - lower) / span : (value / step - lower / step) / (upper / step - lower / step)
        return start + share * (end - start)
    }

    public var ticks: [Double] {
        let factor = Self.factor(of: step)
        return multiples.map { multiple in tick(multiple, factor: factor) }
    }

    var multiples: StrideThrough<Double> {
        let first = (lower / step).rounded()
        let last = (upper / step).rounded()
        return stride(
            from: (first * step).isFinite ? first : first + 1,
            through: (last * step).isFinite ? last : last - 1,
            by: 1
        )
    }

    func tick(_ multiple: Double, factor: Double) -> Double {
        (multiple * step * factor).rounded() / factor
    }

    public static func text(_ value: Double) -> String {
        Formatter.Number().format(value == 0 ? 0 : value)
    }
}

extension Chart.Scale {
    static func step(from least: Double, to most: Double, ticks: Double) -> Double {
        let span = most - least
        let share = span.isFinite ? span / ticks : most / ticks - least / ticks
        let raw = span > 0 ? Swift.max(share, .leastNormalMagnitude) : 1
        var magnitude = 1.0
        while magnitude * 10 <= raw { magnitude *= 10 }
        while magnitude > raw { magnitude /= 10 }
        let fraction = raw / magnitude
        let nice: Double =
            switch fraction {
            case ...1: 1
            case ...2: 2
            case ...5: 5
            default: 10
            }
        return nice * magnitude
    }

    static func factor(of step: Double) -> Double {
        var factor = 1.0
        var scaled = step
        while (scaled - scaled.rounded()).magnitude > 1e-9 * scaled.magnitude {
            scaled *= 10
            factor *= 10
        }
        return factor
    }
}
