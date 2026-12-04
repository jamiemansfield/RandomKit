public protocol Noise: Sendable {
    func get(_ x: Double, _ y: Double, _ z: Double) -> Double
}

extension Noise {
    public func scaled(by scale: Double) -> ScaledNoise<Self> {
        ScaledNoise(self, scale: scale)
    }
}
