public enum Chart {}

extension Chart {
    static func rounded(_ value: Double) -> Double {
        (value * 100).rounded() / 100
    }
}
