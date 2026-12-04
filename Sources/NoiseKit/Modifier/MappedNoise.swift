public struct MappedNoise<Source: Noise>: Noise {
    public let source: Source
    public let transform: @Sendable (Double) -> Double

    public init(_ source: Source, transform: @escaping @Sendable (Double) -> Double) {
        self.source = source
        self.transform = transform
    }

    public func get(_ x: Double, _ y: Double, _ z: Double) -> Double {
        transform(source.get(x, y, z))
    }
}
