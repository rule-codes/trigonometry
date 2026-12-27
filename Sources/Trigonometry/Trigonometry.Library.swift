import Trigonometry_Shims

extension Trigonometry {

    enum Library {}
}

extension Trigonometry.Library {
    @inline(__always) static func sine(_ x: Double) -> Double { trigonometry_sin(x) }
    @inline(__always) static func cosine(_ x: Double) -> Double { trigonometry_cos(x) }
    @inline(__always) static func tangent(_ x: Double) -> Double { trigonometry_tan(x) }
    @inline(__always) static func arcsine(_ x: Double) -> Double { trigonometry_asin(x) }
    @inline(__always) static func arccosine(_ x: Double) -> Double { trigonometry_acos(x) }
    @inline(__always) static func arctangent(_ x: Double) -> Double { trigonometry_atan(x) }
    @inline(__always) static func arctangent(_ y: Double, _ x: Double) -> Double { trigonometry_atan2(y, x) }
    @inline(__always) static func hyperbolicSine(_ x: Double) -> Double { trigonometry_sinh(x) }
    @inline(__always) static func hyperbolicCosine(_ x: Double) -> Double { trigonometry_cosh(x) }
    @inline(__always) static func hyperbolicTangent(_ x: Double) -> Double { trigonometry_tanh(x) }
    @inline(__always) static func hyperbolicArcsine(_ x: Double) -> Double { trigonometry_asinh(x) }
    @inline(__always) static func hyperbolicArccosine(_ x: Double) -> Double { trigonometry_acosh(x) }
    @inline(__always) static func hyperbolicArctangent(_ x: Double) -> Double { trigonometry_atanh(x) }

    @inline(__always) static func sine(_ x: Float) -> Float {
        #if SHADER
            shaderSin(x)
        #else
            trigonometry_sinf(x)
        #endif
    }
    @inline(__always) static func cosine(_ x: Float) -> Float {
        #if SHADER
            shaderCos(x)
        #else
            trigonometry_cosf(x)
        #endif
    }
    @inline(__always) static func tangent(_ x: Float) -> Float { trigonometry_tanf(x) }
    @inline(__always) static func arcsine(_ x: Float) -> Float { trigonometry_asinf(x) }
    @inline(__always) static func arccosine(_ x: Float) -> Float { trigonometry_acosf(x) }
    @inline(__always) static func arctangent(_ x: Float) -> Float { trigonometry_atanf(x) }
    @inline(__always) static func arctangent(_ y: Float, _ x: Float) -> Float {
        #if SHADER
            shaderAtan2(y, x)
        #else
            trigonometry_atan2f(y, x)
        #endif
    }
    @inline(__always) static func hyperbolicSine(_ x: Float) -> Float { trigonometry_sinhf(x) }
    @inline(__always) static func hyperbolicCosine(_ x: Float) -> Float { trigonometry_coshf(x) }
    @inline(__always) static func hyperbolicTangent(_ x: Float) -> Float { trigonometry_tanhf(x) }
    @inline(__always) static func hyperbolicArcsine(_ x: Float) -> Float { trigonometry_asinhf(x) }
    @inline(__always) static func hyperbolicArccosine(_ x: Float) -> Float { trigonometry_acoshf(x) }
    @inline(__always) static func hyperbolicArctangent(_ x: Float) -> Float { trigonometry_atanhf(x) }
}
