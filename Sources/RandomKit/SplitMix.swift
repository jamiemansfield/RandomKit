/// Reference: https://prng.di.unimi.it/splitmix.c
public struct SplitMix: RandomNumberGenerator, Sendable {
    private var x: UInt64

    public init(seed: UInt64) {
        x = seed
    }

    public mutating func next() -> UInt64 {
        x &+= 0x9e3779b97f4a7c15

        var z = x
        z = (z ^ (z >> 30)) &* 0xbf58476d1ce4e5b9
        z = (z ^ (z >> 27)) &* 0x94d049bb133111eb
        return z ^ (z >> 31)
    }
}
