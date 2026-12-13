#if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
    extension Swift::Float16: Trigonometry.`Protocol` {
        public static func sin(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.sine(Float(x))) }
        public static func cos(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.cosine(Float(x))) }
        public static func tan(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.tangent(Float(x))) }
        public static func asin(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.arcsine(Float(x))) }
        public static func acos(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.arccosine(Float(x))) }
        public static func atan(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.arctangent(Float(x))) }
        public static func atan2(_ y: Float16, _ x: Float16) -> Float16 {
            Float16(Trigonometry.Library.arctangent(Float(y), Float(x)))
        }
        public static func sinh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicSine(Float(x))) }
        public static func cosh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicCosine(Float(x))) }
        public static func tanh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicTangent(Float(x))) }
        public static func asinh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicArcsine(Float(x))) }
        public static func acosh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicArccosine(Float(x))) }
        public static func atanh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicArctangent(Float(x))) }
    }
#endif
