import Testing

@testable import NoiseKit

struct SummedNoiseTests {
    let noise = ConstantNoise(1) + CoordinateNoise()

    @Test(
        "SummedNoise correctly sums outputs",
        arguments: [
            (0.0, 0.1, 0.2),
            (1.0, 2.0, 3.0),
        ]
    )
    func get(x: Double, y: Double, z: Double) {
        // ConstantNoise always produces the same result, regardless of the XYZ input.
        // CoordinateNoise produces (x + y + z).
        #expect(noise.get(x, y, z) == 1 + (x + y + z))
    }
}
