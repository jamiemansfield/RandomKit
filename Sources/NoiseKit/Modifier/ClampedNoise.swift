public struct ClampedNoise<Source: Noise>: Noise {
    public let source: Source
    public let range: ClosedRange<Double>

    public init(_ source: Source, range: ClosedRange<Double>) {
        self.source = source
        self.range = range
    }

    public func get(_ x: Double, _ y: Double, _ z: Double) -> Double {
        let result = source.get(x, y, z)
        return min(max(result, range.lowerBound), range.upperBound)
    }
}
