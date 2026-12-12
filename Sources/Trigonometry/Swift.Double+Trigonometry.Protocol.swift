extension Swift::Double: Trigonometry.`Protocol` {
    public static func sin(_ x: Double) -> Double { Trigonometry.Library.sine(x) }
    public static func cos(_ x: Double) -> Double { Trigonometry.Library.cosine(x) }
    public static func tan(_ x: Double) -> Double { Trigonometry.Library.tangent(x) }
    public static func asin(_ x: Double) -> Double { Trigonometry.Library.arcsine(x) }
    public static func acos(_ x: Double) -> Double { Trigonometry.Library.arccosine(x) }
    public static func atan(_ x: Double) -> Double { Trigonometry.Library.arctangent(x) }
    public static func atan2(_ y: Double, _ x: Double) -> Double { Trigonometry.Library.arctangent(y, x) }
    public static func sinh(_ x: Double) -> Double { Trigonometry.Library.hyperbolicSine(x) }
    public static func cosh(_ x: Double) -> Double { Trigonometry.Library.hyperbolicCosine(x) }
    public static func tanh(_ x: Double) -> Double { Trigonometry.Library.hyperbolicTangent(x) }
    public static func asinh(_ x: Double) -> Double { Trigonometry.Library.hyperbolicArcsine(x) }
    public static func acosh(_ x: Double) -> Double { Trigonometry.Library.hyperbolicArccosine(x) }
    public static func atanh(_ x: Double) -> Double { Trigonometry.Library.hyperbolicArctangent(x) }
}
