public struct SummedNoise<Left: Noise, Right: Noise>: Noise {
    public let left: Left
    public let right: Right

    public init(_ left: Left, _ right: Right) {
        self.left = left
        self.right = right
    }

    public func get(_ x: Double, _ y: Double, _ z: Double) -> Double {
        left.get(x, y, z) + right.get(x, y, z)
    }
}
