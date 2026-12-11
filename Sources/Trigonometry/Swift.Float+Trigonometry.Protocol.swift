#if canImport(Darwin)
    import Darwin
    extension Swift::Float: Trigonometry.`Protocol` {
        public static func sin(_ x: Float) -> Float { Darwin.sinf(x) }
        public static func cos(_ x: Float) -> Float { Darwin.cosf(x) }
        public static func tan(_ x: Float) -> Float { Darwin.tanf(x) }
        public static func asin(_ x: Float) -> Float { Darwin.asinf(x) }
        public static func acos(_ x: Float) -> Float { Darwin.acosf(x) }
        public static func atan(_ x: Float) -> Float { Darwin.atanf(x) }
        public static func atan2(_ y: Float, _ x: Float) -> Float { Darwin.atan2f(y, x) }
        public static func sinh(_ x: Float) -> Float { Darwin.sinhf(x) }
        public static func cosh(_ x: Float) -> Float { Darwin.coshf(x) }
        public static func tanh(_ x: Float) -> Float { Darwin.tanhf(x) }
        public static func asinh(_ x: Float) -> Float { Darwin.asinhf(x) }
        public static func acosh(_ x: Float) -> Float { Darwin.acoshf(x) }
        public static func atanh(_ x: Float) -> Float { Darwin.atanhf(x) }
    }
#elseif canImport(Glibc)
    import Glibc
    extension Swift::Float: Trigonometry.`Protocol` {
        public static func sin(_ x: Float) -> Float { Glibc.sinf(x) }
        public static func cos(_ x: Float) -> Float { Glibc.cosf(x) }
        public static func tan(_ x: Float) -> Float { Glibc.tanf(x) }
        public static func asin(_ x: Float) -> Float { Glibc.asinf(x) }
        public static func acos(_ x: Float) -> Float { Glibc.acosf(x) }
        public static func atan(_ x: Float) -> Float { Glibc.atanf(x) }
        public static func atan2(_ y: Float, _ x: Float) -> Float { Glibc.atan2f(y, x) }
        public static func sinh(_ x: Float) -> Float { Glibc.sinhf(x) }
        public static func cosh(_ x: Float) -> Float { Glibc.coshf(x) }
        public static func tanh(_ x: Float) -> Float { Glibc.tanhf(x) }
        public static func asinh(_ x: Float) -> Float { Glibc.asinhf(x) }
        public static func acosh(_ x: Float) -> Float { Glibc.acoshf(x) }
        public static func atanh(_ x: Float) -> Float { Glibc.atanhf(x) }
    }
#elseif canImport(Musl)
    import Musl
    extension Swift::Float: Trigonometry.`Protocol` {
        public static func sin(_ x: Float) -> Float { Musl.sinf(x) }
        public static func cos(_ x: Float) -> Float { Musl.cosf(x) }
        public static func tan(_ x: Float) -> Float { Musl.tanf(x) }
        public static func asin(_ x: Float) -> Float { Musl.asinf(x) }
        public static func acos(_ x: Float) -> Float { Musl.acosf(x) }
        public static func atan(_ x: Float) -> Float { Musl.atanf(x) }
        public static func atan2(_ y: Float, _ x: Float) -> Float { Musl.atan2f(y, x) }
        public static func sinh(_ x: Float) -> Float { Musl.sinhf(x) }
        public static func cosh(_ x: Float) -> Float { Musl.coshf(x) }
        public static func tanh(_ x: Float) -> Float { Musl.tanhf(x) }
        public static func asinh(_ x: Float) -> Float { Musl.asinhf(x) }
        public static func acosh(_ x: Float) -> Float { Musl.acoshf(x) }
        public static func atanh(_ x: Float) -> Float { Musl.atanhf(x) }
    }
#elseif canImport(Android)
    import Android
    extension Swift::Float: Trigonometry.`Protocol` {
        public static func sin(_ x: Float) -> Float { Android.sinf(x) }
        public static func cos(_ x: Float) -> Float { Android.cosf(x) }
        public static func tan(_ x: Float) -> Float { Android.tanf(x) }
        public static func asin(_ x: Float) -> Float { Android.asinf(x) }
        public static func acos(_ x: Float) -> Float { Android.acosf(x) }
        public static func atan(_ x: Float) -> Float { Android.atanf(x) }
        public static func atan2(_ y: Float, _ x: Float) -> Float { Android.atan2f(y, x) }
        public static func sinh(_ x: Float) -> Float { Android.sinhf(x) }
        public static func cosh(_ x: Float) -> Float { Android.coshf(x) }
        public static func tanh(_ x: Float) -> Float { Android.tanhf(x) }
        public static func asinh(_ x: Float) -> Float { Android.asinhf(x) }
        public static func acosh(_ x: Float) -> Float { Android.acoshf(x) }
        public static func atanh(_ x: Float) -> Float { Android.atanhf(x) }
    }
#elseif canImport(ucrt)
    import ucrt
    extension Swift::Float: Trigonometry.`Protocol` {
        public static func sin(_ x: Float) -> Float { ucrt.sinf(x) }
        public static func cos(_ x: Float) -> Float { ucrt.cosf(x) }
        public static func tan(_ x: Float) -> Float { ucrt.tanf(x) }
        public static func asin(_ x: Float) -> Float { ucrt.asinf(x) }
        public static func acos(_ x: Float) -> Float { ucrt.acosf(x) }
        public static func atan(_ x: Float) -> Float { ucrt.atanf(x) }
        public static func atan2(_ y: Float, _ x: Float) -> Float { ucrt.atan2f(y, x) }
        public static func sinh(_ x: Float) -> Float { ucrt.sinhf(x) }
        public static func cosh(_ x: Float) -> Float { ucrt.coshf(x) }
        public static func tanh(_ x: Float) -> Float { ucrt.tanhf(x) }
        public static func asinh(_ x: Float) -> Float { ucrt.asinhf(x) }
        public static func acosh(_ x: Float) -> Float { ucrt.acoshf(x) }
        public static func atanh(_ x: Float) -> Float { ucrt.atanhf(x) }
    }
#else
    #error("Trigonometry needs a C math library on this platform")
#endif
