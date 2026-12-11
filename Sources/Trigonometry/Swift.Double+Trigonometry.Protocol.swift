#if canImport(Darwin)
    import Darwin
    extension Swift::Double: Trigonometry.`Protocol` {
        public static func sin(_ x: Double) -> Double { Darwin.sin(x) }
        public static func cos(_ x: Double) -> Double { Darwin.cos(x) }
        public static func tan(_ x: Double) -> Double { Darwin.tan(x) }
        public static func asin(_ x: Double) -> Double { Darwin.asin(x) }
        public static func acos(_ x: Double) -> Double { Darwin.acos(x) }
        public static func atan(_ x: Double) -> Double { Darwin.atan(x) }
        public static func atan2(_ y: Double, _ x: Double) -> Double { Darwin.atan2(y, x) }
        public static func sinh(_ x: Double) -> Double { Darwin.sinh(x) }
        public static func cosh(_ x: Double) -> Double { Darwin.cosh(x) }
        public static func tanh(_ x: Double) -> Double { Darwin.tanh(x) }
        public static func asinh(_ x: Double) -> Double { Darwin.asinh(x) }
        public static func acosh(_ x: Double) -> Double { Darwin.acosh(x) }
        public static func atanh(_ x: Double) -> Double { Darwin.atanh(x) }
    }
#elseif canImport(Glibc)
    import Glibc
    extension Swift::Double: Trigonometry.`Protocol` {
        public static func sin(_ x: Double) -> Double { Glibc.sin(x) }
        public static func cos(_ x: Double) -> Double { Glibc.cos(x) }
        public static func tan(_ x: Double) -> Double { Glibc.tan(x) }
        public static func asin(_ x: Double) -> Double { Glibc.asin(x) }
        public static func acos(_ x: Double) -> Double { Glibc.acos(x) }
        public static func atan(_ x: Double) -> Double { Glibc.atan(x) }
        public static func atan2(_ y: Double, _ x: Double) -> Double { Glibc.atan2(y, x) }
        public static func sinh(_ x: Double) -> Double { Glibc.sinh(x) }
        public static func cosh(_ x: Double) -> Double { Glibc.cosh(x) }
        public static func tanh(_ x: Double) -> Double { Glibc.tanh(x) }
        public static func asinh(_ x: Double) -> Double { Glibc.asinh(x) }
        public static func acosh(_ x: Double) -> Double { Glibc.acosh(x) }
        public static func atanh(_ x: Double) -> Double { Glibc.atanh(x) }
    }
#elseif canImport(Musl)
    import Musl
    extension Swift::Double: Trigonometry.`Protocol` {
        public static func sin(_ x: Double) -> Double { Musl.sin(x) }
        public static func cos(_ x: Double) -> Double { Musl.cos(x) }
        public static func tan(_ x: Double) -> Double { Musl.tan(x) }
        public static func asin(_ x: Double) -> Double { Musl.asin(x) }
        public static func acos(_ x: Double) -> Double { Musl.acos(x) }
        public static func atan(_ x: Double) -> Double { Musl.atan(x) }
        public static func atan2(_ y: Double, _ x: Double) -> Double { Musl.atan2(y, x) }
        public static func sinh(_ x: Double) -> Double { Musl.sinh(x) }
        public static func cosh(_ x: Double) -> Double { Musl.cosh(x) }
        public static func tanh(_ x: Double) -> Double { Musl.tanh(x) }
        public static func asinh(_ x: Double) -> Double { Musl.asinh(x) }
        public static func acosh(_ x: Double) -> Double { Musl.acosh(x) }
        public static func atanh(_ x: Double) -> Double { Musl.atanh(x) }
    }
#elseif canImport(Android)
    import Android
    extension Swift::Double: Trigonometry.`Protocol` {
        public static func sin(_ x: Double) -> Double { Android.sin(x) }
        public static func cos(_ x: Double) -> Double { Android.cos(x) }
        public static func tan(_ x: Double) -> Double { Android.tan(x) }
        public static func asin(_ x: Double) -> Double { Android.asin(x) }
        public static func acos(_ x: Double) -> Double { Android.acos(x) }
        public static func atan(_ x: Double) -> Double { Android.atan(x) }
        public static func atan2(_ y: Double, _ x: Double) -> Double { Android.atan2(y, x) }
        public static func sinh(_ x: Double) -> Double { Android.sinh(x) }
        public static func cosh(_ x: Double) -> Double { Android.cosh(x) }
        public static func tanh(_ x: Double) -> Double { Android.tanh(x) }
        public static func asinh(_ x: Double) -> Double { Android.asinh(x) }
        public static func acosh(_ x: Double) -> Double { Android.acosh(x) }
        public static func atanh(_ x: Double) -> Double { Android.atanh(x) }
    }
#elseif canImport(ucrt)
    import ucrt
    extension Swift::Double: Trigonometry.`Protocol` {
        public static func sin(_ x: Double) -> Double { ucrt.sin(x) }
        public static func cos(_ x: Double) -> Double { ucrt.cos(x) }
        public static func tan(_ x: Double) -> Double { ucrt.tan(x) }
        public static func asin(_ x: Double) -> Double { ucrt.asin(x) }
        public static func acos(_ x: Double) -> Double { ucrt.acos(x) }
        public static func atan(_ x: Double) -> Double { ucrt.atan(x) }
        public static func atan2(_ y: Double, _ x: Double) -> Double { ucrt.atan2(y, x) }
        public static func sinh(_ x: Double) -> Double { ucrt.sinh(x) }
        public static func cosh(_ x: Double) -> Double { ucrt.cosh(x) }
        public static func tanh(_ x: Double) -> Double { ucrt.tanh(x) }
        public static func asinh(_ x: Double) -> Double { ucrt.asinh(x) }
        public static func acosh(_ x: Double) -> Double { ucrt.acosh(x) }
        public static func atanh(_ x: Double) -> Double { ucrt.atanh(x) }
    }
#else
    #error("Trigonometry needs a C math library on this platform")
#endif
