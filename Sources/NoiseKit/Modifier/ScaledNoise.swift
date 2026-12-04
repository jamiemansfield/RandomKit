public struct ScaledNoise<Source: Noise>: Noise {
    public let source: Source
    public let scale: Double

    public init(_ source: Source, scale: Double) {
        self.source = source
        self.scale = scale
    }

    public func get(_ x: Double, _ y: Double, _ z: Double) -> Double {
        source.get(x * scale, y * scale, z * scale)
    }
}
