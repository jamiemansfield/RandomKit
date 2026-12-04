import Testing

@testable import NoiseKit

struct AmplifiedNoiseTests {
    let constantNoise = ConstantNoise(1).amplified(by: 10)
    let coordinateNoise = CoordinateNoise().amplified(by: 10)

    @Test(
        "AmplifiedNoise correctly amplifies output",
        arguments: [
            (0.0, 0.1, 0.2),
            (1.0, 2.0, 3.0),
        ]
    )
    func get(x: Double, y: Double, z: Double) {
        // ConstantNoise always produces the same result, regardless of the XYZ input.
        #expect(constantNoise.get(x, y, z) == 10)

        // CoordinateNoise produces (x + y + z).
        #expect(coordinateNoise.get(x, y, z) == 10 * (x + y + z))
    }
}
