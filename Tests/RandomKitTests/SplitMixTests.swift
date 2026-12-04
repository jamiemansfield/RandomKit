import Testing

@testable import RandomKit

struct SplitMixTests {
    @Test(
        "SplitMix matches test vectors",
        arguments: [
            // https://hawkynt.github.io/Cipher/docs/algorithms/random-number-generators/splitmix64.html#test-vectors
            (
                UInt64(0),
                [
                    0xe220a8397b1dcdaf,
                    0x6e789e6aa1b965f4,
                    0x06c45d188009454f,
                    0xf88bb8a8724c81ec,
                    0x1b39896a51a8749b,
                    0x53cb9f0c747ea2ea,
                    0x2c829abe1f4532e1,
                    0xc584133ac916ab3c,
                ],
            ),
            (
                UInt64(1),
                [
                    0x910a2dec89025cc1,
                    0xbeeb8da1658eec67,
                    0xf893a2eefb32555e,
                    0x71c18690ee42c90b,
                    0x71bb54d8d101b5b9,
                ],
            ),
            (
                UInt64(42),
                [
                    0xbdd732262feb6e95,
                    0x28efe333b266f103,
                    0x47526757130f9f52,
                    0x581ce1ff0e4ae394,
                    0x09bc585a244823f2,
                ],
            ),
            (
                UInt64(1234567),
                [
                    0x599ed017fb08fc85,
                    0x2c73f08458540fa5,
                    0x883ebce5a3f27c77,
                    0x3fbef740e9177b3f,
                    0xe3b8346708cb5ecd,
                ],
            ),
            (
                UInt64(987654321),
                [
                    0xb0de530201a9d17c,
                    0xe0b60b3994b35aa2,
                    0xe048f39adc9ee4a0,
                    0x867287110e89eb48,
                    0xbfb28d8c1560f051,
                ],
            ),
        ]
    )
    func testVectors(seed: UInt64, expected: [UInt64]) {
        var rng = SplitMix(seed: seed)
        let actual = expected.map { _ in rng.next() }
        #expect(actual == expected)
    }
}
