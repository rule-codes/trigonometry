extension Swift::Float: Trigonometry.`Protocol` {
    public static func sin(_ x: Float) -> Float { Trigonometry.Library.sine(x) }
    public static func cos(_ x: Float) -> Float { Trigonometry.Library.cosine(x) }
    public static func tan(_ x: Float) -> Float { Trigonometry.Library.tangent(x) }
    public static func asin(_ x: Float) -> Float { Trigonometry.Library.arcsine(x) }
    public static func acos(_ x: Float) -> Float { Trigonometry.Library.arccosine(x) }
    public static func atan(_ x: Float) -> Float { Trigonometry.Library.arctangent(x) }
    public static func atan2(_ y: Float, _ x: Float) -> Float { Trigonometry.Library.arctangent(y, x) }
    public static func sinh(_ x: Float) -> Float { Trigonometry.Library.hyperbolicSine(x) }
    public static func cosh(_ x: Float) -> Float { Trigonometry.Library.hyperbolicCosine(x) }
    public static func tanh(_ x: Float) -> Float { Trigonometry.Library.hyperbolicTangent(x) }
    public static func asinh(_ x: Float) -> Float { Trigonometry.Library.hyperbolicArcsine(x) }
    public static func acosh(_ x: Float) -> Float { Trigonometry.Library.hyperbolicArccosine(x) }
    public static func atanh(_ x: Float) -> Float { Trigonometry.Library.hyperbolicArctangent(x) }
}
