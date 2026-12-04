import Testing

@testable import InterpolationKit

struct InterpolationTests {
    @Test(
        "Linear interpolation correctly calculated",
        arguments: [
            (0, 10, 0, 0),
            (0, 10, 0.25, 2.5),
            (0, 10, 0.5, 5),
            (10, 20, 0.75, 17.5),
        ]
    )
    func linear(a: Double, b: Double, t: Double, output: Double) {
        #expect(Interpolation.linear(from: a, to: b, at: t) == output)
    }
}
