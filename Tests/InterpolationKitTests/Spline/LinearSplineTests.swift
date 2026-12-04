import Testing

@testable import InterpolationKit

struct LinearSplineTests {
    let spline = LinearSpline(points: [
        (0, 2),
        (10, 20),
        (20, 30),
    ])

    @Test(
        "LinearSpline correctly calculates values",
        arguments: [
            // Boundaries
            (0, 2),
            (10, 20),
            (20, 30),

            // Interpolated
            (5, 11),
            (15, 25),
        ]
    )
    func get(x: Double, y: Double) {
        #expect(spline.get(x) == y)
    }
}
