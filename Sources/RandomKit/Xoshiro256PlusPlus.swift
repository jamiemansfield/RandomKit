/// Reference: https://prng.di.unimi.it/xoshiro256plusplus.c
public struct Xoshiro256PlusPlus: RandomNumberGenerator, Sendable {
    private var s: (UInt64, UInt64, UInt64, UInt64)

    public init(seed: UInt64) {
        var rng = SplitMix(seed: seed)
        s = (rng.next(), rng.next(), rng.next(), rng.next())
    }

    public mutating func next() -> UInt64 {
        let result = Self.rotl(s.0 &+ s.3, 23) &+ s.0

        let t = s.1 << 17

        s.2 ^= s.0
        s.3 ^= s.1
        s.1 ^= s.2
        s.0 ^= s.3

        s.2 ^= t

        s.3 = Self.rotl(s.3, 45)

        return result
    }

    private static func rotl(_ x: UInt64, _ k: Int) -> UInt64 {
        (x << k) | (x >> (64 - k))
    }
}
