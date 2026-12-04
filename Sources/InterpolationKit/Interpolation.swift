/// Reference: https://paulbourke.net/miscellaneous/interpolation/
public enum Interpolation {
    public static func linear(
        from a: Double,
        to b: Double,
        at t: Double,
    ) -> Double {
        a + (b - a) * t
    }
}
