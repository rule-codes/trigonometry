#if canImport(Darwin)
    import Darwin
#elseif canImport(Glibc)
    import Glibc
#elseif canImport(Musl)
    import Musl
#elseif canImport(Android)
    import Android
#elseif canImport(ucrt)
    import ucrt
#else
    #error("Trigonometry needs a C math library on this platform")
#endif

extension Trigonometry {

    enum Library {}
}

extension Trigonometry.Library {
    @inline(__always) static func sine(_ x: Double) -> Double { sin(x) }
    @inline(__always) static func cosine(_ x: Double) -> Double { cos(x) }
    @inline(__always) static func tangent(_ x: Double) -> Double { tan(x) }
    @inline(__always) static func arcsine(_ x: Double) -> Double { asin(x) }
    @inline(__always) static func arccosine(_ x: Double) -> Double { acos(x) }
    @inline(__always) static func arctangent(_ x: Double) -> Double { atan(x) }
    @inline(__always) static func arctangent(_ y: Double, _ x: Double) -> Double { atan2(y, x) }
    @inline(__always) static func hyperbolicSine(_ x: Double) -> Double { sinh(x) }
    @inline(__always) static func hyperbolicCosine(_ x: Double) -> Double { cosh(x) }
    @inline(__always) static func hyperbolicTangent(_ x: Double) -> Double { tanh(x) }
    @inline(__always) static func hyperbolicArcsine(_ x: Double) -> Double { asinh(x) }
    @inline(__always) static func hyperbolicArccosine(_ x: Double) -> Double { acosh(x) }
    @inline(__always) static func hyperbolicArctangent(_ x: Double) -> Double { atanh(x) }

    @inline(__always) static func sine(_ x: Float) -> Float { sinf(x) }
    @inline(__always) static func cosine(_ x: Float) -> Float { cosf(x) }
    @inline(__always) static func tangent(_ x: Float) -> Float { tanf(x) }
    @inline(__always) static func arcsine(_ x: Float) -> Float { asinf(x) }
    @inline(__always) static func arccosine(_ x: Float) -> Float { acosf(x) }
    @inline(__always) static func arctangent(_ x: Float) -> Float { atanf(x) }
    @inline(__always) static func arctangent(_ y: Float, _ x: Float) -> Float { atan2f(y, x) }
    @inline(__always) static func hyperbolicSine(_ x: Float) -> Float { sinhf(x) }
    @inline(__always) static func hyperbolicCosine(_ x: Float) -> Float { coshf(x) }
    @inline(__always) static func hyperbolicTangent(_ x: Float) -> Float { tanhf(x) }
    @inline(__always) static func hyperbolicArcsine(_ x: Float) -> Float { asinhf(x) }
    @inline(__always) static func hyperbolicArccosine(_ x: Float) -> Float { acoshf(x) }
    @inline(__always) static func hyperbolicArctangent(_ x: Float) -> Float { atanhf(x) }
}
