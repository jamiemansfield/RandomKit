public struct LinearSpline: Spline {
    public let points: [(x: Double, y: Double)]

    public init(points: [(x: Double, y: Double)]) {
        self.points = points
    }

    public func get(_ x: Double) -> Double {
        // Get the spline point before and after the value
        var before = points.first!
        var after = points.last!

        for point in points {
            if point.x == x {
                return point.y
            }

            if point.x < x {
                before = point
            }

            if point.x > x {
                after = point
                break
            }
        }

        return Interpolation.linear(
            from: before.y,
            to: after.y,
            at: (x - before.x) / (after.x - before.x),
        )
    }
}
