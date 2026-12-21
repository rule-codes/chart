import Formatter

extension Chart {
    public struct Scale: Sendable, Hashable {
        public let lower: Double
        public let upper: Double
        public let step: Double
        public let start: Double
        public let end: Double

        public init(covering values: [Double], from start: Double, to end: Double) {
            var extent = Extent()
            extent.include(values)
            self.init(extent: extent, from: start, to: end)
        }

        public init(extent: Extent, from start: Double, to end: Double) {
            let least = extent.least
            let most = extent.most
            let step = Self.step(spanning: most - least, ticks: 5)
            self.lower = (least / step).rounded(.down) * step
            self.upper = Swift.max(self.lower + step, (most / step).rounded(.up) * step)
            self.step = step
            self.start = start
            self.end = end
        }
    }
}

extension Chart.Scale {
    public func callAsFunction(_ value: Double) -> Double {
        start + (value - lower) / (upper - lower) * (end - start)
    }

    public var ticks: [Double] {
        let digits = Self.digits(of: step)
        return (0..<tickCount).map { index in tick(index, digits: digits) }
    }

    var tickCount: Int {
        Int(((upper - lower) / step).rounded()) + 1
    }

    func tick(_ index: Int, digits: Int) -> Double {
        Self.round(lower + Double(index) * step, digits: digits)
    }

    public static func text(_ value: Double) -> String {
        Formatter.Number().format(value == 0 ? 0 : value)
    }
}

extension Chart.Scale {
    static func step(spanning span: Double, ticks: Int) -> Double {
        let raw = span > 0 ? span / Double(ticks) : 1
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

    static func digits(of step: Double) -> Int {
        var digits = 0
        var scaled = step
        while digits < 12, (scaled - scaled.rounded()).magnitude > 1e-9 * Swift.max(1, scaled.magnitude) {
            scaled *= 10
            digits += 1
        }
        return digits
    }

    static func round(_ value: Double, digits: Int) -> Double {
        var factor = 1.0
        for _ in 0..<digits { factor *= 10 }
        return (value * factor).rounded() / factor
    }
}
