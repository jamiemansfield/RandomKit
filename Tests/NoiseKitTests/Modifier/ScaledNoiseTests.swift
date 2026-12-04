import Testing

@testable import NoiseKit

struct ScaledNoiseTests {
    let constantNoise = ConstantNoise(1).scaled(by: 10)
    let coordinateNoise = CoordinateNoise().scaled(by: 10)

    @Test(
        "ScaledNoise correctly scales inputs",
        arguments: [
            (0.0, 0.1, 0.2),
            (1.0, 2.0, 3.0),
        ]
    )
    func get(x: Double, y: Double, z: Double) {
        // ConstantNoise always produces the same result, regardless of the XYZ input.
        #expect(constantNoise.get(x, y, z) == 1)

        // CoordinateNoise produces (x + y + z).
        #expect(coordinateNoise.get(x, y, z) == (10 * x + 10 * y + 10 * z))
    }
}
