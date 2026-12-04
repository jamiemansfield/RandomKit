import Testing

@testable import NoiseKit

struct MappedNoiseTests {
    let noise = CoordinateNoise().map {
        if $0 > 10 {
            100
        } else {
            $0
        }
    }

    @Test(
        "MappedNoise correctly maps output",
        arguments: [
            (2, 3, 5, 10.0),
            (0.0, 0.0, 11.0, 100),
        ]
    )
    func get(x: Double, y: Double, z: Double, output: Double) {
        // CoordinateNoise produces (x + y + z).
        #expect(noise.get(x, y, z) == output)
    }
}
