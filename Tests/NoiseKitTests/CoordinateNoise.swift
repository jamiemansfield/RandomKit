import NoiseKit

struct CoordinateNoise: Noise {
    func get(_ x: Double, _ y: Double, _ z: Double) -> Double {
        x + y + z
    }
}
