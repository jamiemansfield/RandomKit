public struct AmplifiedNoise<Source: Noise>: Noise {
    public let source: Source
    public let amplitude: Double

    public init(_ source: Source, amplitude: Double) {
        self.source = source
        self.amplitude = amplitude
    }

    public func get(_ x: Double, _ y: Double, _ z: Double) -> Double {
        source.get(x, y, z) * amplitude
    }
}
