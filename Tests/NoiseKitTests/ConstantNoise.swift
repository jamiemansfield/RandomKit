import NoiseKit

struct ConstantNoise: Noise {
    let value: Double

    init(_ value: Double) {
        self.value = value
    }

    func get(_ x: Double, _ y: Double, _ z: Double) -> Double {
        value
    }
}
