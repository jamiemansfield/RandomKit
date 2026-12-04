public protocol Noise: Sendable {
    func get(_ x: Double, _ y: Double, _ z: Double) -> Double
}

extension Noise {
    public func scaled(by scale: Double) -> ScaledNoise<Self> {
        ScaledNoise(self, scale: scale)
    }

    public func amplified(by amplitude: Double) -> AmplifiedNoise<Self> {
        AmplifiedNoise(self, amplitude: amplitude)
    }

    public static func + <Right: Noise>(lhs: Self, rhs: Right) -> SummedNoise<Self, Right> {
        SummedNoise(lhs, rhs)
    }
}
