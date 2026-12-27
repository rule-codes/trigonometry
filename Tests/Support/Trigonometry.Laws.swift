public import Trigonometry

extension Trigonometry {

    public enum Laws {}
}

extension Trigonometry.Laws {

    @inlinable
    static func near<T: FloatingPoint>(_ value: T, _ expected: T, within tolerance: T) -> Bool {
        (value - expected).magnitude <= tolerance
    }

    @inlinable
    static func negativeZero<T: FloatingPoint>(_ value: T) -> Bool {
        value == 0 && value.sign == .minus
    }
}

extension Trigonometry.Laws {

    @inlinable
    public static func radians<T: Trigonometry.Circular>(
        circular _: T.Type,
        within tolerance: T = 4 * .ulpOfOne
    ) -> Bool {
        T.sin(0) == 0
            && T.cos(0) == 1
            && T.tan(0) == 0
            && near(T.sin(.pi / 2), 1, within: tolerance)
            && near(T.cos(.pi), -1, within: tolerance)
            && near(T.tan(.pi / 4), 1, within: tolerance)
    }

    @inlinable
    public static func principal<T: Trigonometry.Circular>(
        circular _: T.Type,
        within tolerance: T = 4 * .ulpOfOne
    ) -> Bool {
        near(T.asin(1), .pi / 2, within: tolerance)
            && near(T.asin(-1), -.pi / 2, within: tolerance)
            && T.acos(1) == 0
            && near(T.acos(-1), .pi, within: tolerance)
            && near(T.atan(.infinity), .pi / 2, within: tolerance)
            && near(T.atan(-.infinity), -.pi / 2, within: tolerance)
    }

    @inlinable
    public static func domain<T: Trigonometry.Circular>(circular _: T.Type) -> Bool {
        T.asin(2).isNaN
            && T.asin(-2).isNaN
            && T.acos(2).isNaN
            && T.acos(-2).isNaN
            && T.sin(.infinity).isNaN
            && T.cos(.infinity).isNaN
            && T.sin(.nan).isNaN
            && T.cos(.nan).isNaN
    }

    @inlinable
    public static func bounds<T: Trigonometry.Hyperbolic>(hyperbolic _: T.Type) -> Bool {
        T.acosh(0).isNaN
            && T.acosh(-1).isNaN
            && T.atanh(2).isNaN
            && T.atanh(-2).isNaN
    }

    @inlinable
    public static func limits<T: Trigonometry.Hyperbolic>(hyperbolic _: T.Type) -> Bool {
        T.atanh(1) == .infinity
            && T.atanh(-1) == -.infinity
            && T.asinh(-.infinity) == -.infinity
            && T.asinh(.infinity) == .infinity
            && T.tanh(.infinity) == 1
            && T.tanh(-.infinity) == -1
    }

    @inlinable
    public static func zero<T: Trigonometry.Circular>(
        circular _: T.Type,
        within tolerance: T = 4 * .ulpOfOne
    ) -> Bool {
        negativeZero(T.sin(-T.zero))
            && near(T.atan2(T.zero, -T.zero), .pi, within: tolerance)
            && near(T.atan2(-T.zero, -T.zero), -.pi, within: tolerance)
            && negativeZero(T.atan2(-T.zero, T.zero))
    }

    @inlinable
    public static func parity<T: Trigonometry.Hyperbolic>(hyperbolic _: T.Type) -> Bool {
        negativeZero(T.sinh(-T.zero))
            && negativeZero(T.tanh(-T.zero))
            && T.cosh(-T.zero) == 1
    }
}

extension Trigonometry.Laws {

    @inlinable
    public static func gudermannian<T: Trigonometry.`Protocol`>(
        _: T.Type,
        within tolerance: T = 16 * .ulpOfOne
    ) -> Bool {
        [T(-2), T(-1) / 2, T.zero, T(1) / 4, T(1), T(3)].allSatisfy { x in
            let angle = T.atan(T.sinh(x))
            return near(T.sin(angle), T.tanh(x), within: tolerance)
                && near(T.cos(angle), 1 / T.cosh(x), within: tolerance)
        }
    }
}
