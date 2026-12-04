/// Reference: https://thebookofshaders.com/13/
public struct FractalNoise<Source: Noise>: Noise {
    public let source: Source

    public let octaves: Int
    public let lacunarity: Double
    public let gain: Double

    public init(
        _ source: Source,
        octaves: Int,
        lacunarity: Double = 2.0,
        gain: Double = 0.5,
    ) {
        self.source = source
        self.octaves = octaves
        self.lacunarity = lacunarity
        self.gain = gain
    }

    public func get(_ x: Double, _ y: Double, _ z: Double) -> Double {
        var result = 0.0

        var frequency = 1.0
        var amplitude = 1.0

        for _ in 0..<octaves {
            result += amplitude * source.get(
                x * frequency,
                y * frequency,
                z * frequency,
            )

            frequency *= lacunarity
            amplitude *= gain
        }

        return result
    }
}
