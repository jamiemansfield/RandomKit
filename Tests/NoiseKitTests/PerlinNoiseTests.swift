import Testing

@testable import NoiseKit

struct PerlinNoiseTests {
    let noise = PerlinNoise()

    @Test(
        "PerlinNoise matches reference implementation",
        arguments: [
            // These values have been produced by Ken Perlin's reference
            // implementation.
            (0.0, 0.0),
            (0.1, 0.1861607143544832),
            (0.2, 0.2700762189135872),
            (0.3, 0.1589896560844031),
            (0.4, -0.08896188689940487),
            (0.5, -0.25),
            (0.6, -0.16051559745454075),
            (0.7, 0.08423959860395491),
            (0.8, 0.23906568262123545),
            (0.9, 0.1830566093064187),
            (1.0, 0.0),
        ]
    )
    func matchesReference(n: Double, expected: Double) {
        #expect(noise.get(n, n, n) == expected)
    }
}
