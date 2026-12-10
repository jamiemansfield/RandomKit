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

    public func fractal(
        octaves: Int,
        lacunarity: Double = 2.0,
        gain: Double = 0.5,
        normalised: Bool = true,
    ) -> FractalNoise<Self> {
        FractalNoise(
            self,
            octaves: octaves,
            lacunarity: lacunarity,
            gain: gain,
            normalised: normalised,
        )
    }

    public func clamped(
        to range: ClosedRange<Double> = -1...1
    ) -> ClampedNoise<Self> {
        ClampedNoise(self, range: range)
    }

    public func map(
        _ transform: @escaping @Sendable (Double) -> Double
    ) -> MappedNoise<Self> {
        MappedNoise(self, transform: transform)
    }

    public static func + <Right: Noise>(lhs: Self, rhs: Right) -> SummedNoise<Self, Right> {
        SummedNoise(lhs, rhs)
    }
}
