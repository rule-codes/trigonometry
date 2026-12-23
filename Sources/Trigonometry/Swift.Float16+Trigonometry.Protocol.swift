#if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
    extension Swift::Float16: Trigonometry.`Protocol` {
        public static func sin(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.sine(Double(x))) }
        public static func cos(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.cosine(Double(x))) }
        public static func tan(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.tangent(Double(x))) }
        public static func asin(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.arcsine(Double(x))) }
        public static func acos(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.arccosine(Double(x))) }
        public static func atan(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.arctangent(Double(x))) }
        public static func atan2(_ y: Float16, _ x: Float16) -> Float16 { Float16(Trigonometry.Library.arctangent(Double(y), Double(x))) }
        public static func sinh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicSine(Double(x))) }
        public static func cosh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicCosine(Double(x))) }
        public static func tanh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicTangent(Double(x))) }
        public static func asinh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicArcsine(Double(x))) }
        public static func acosh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicArccosine(Double(x))) }
        public static func atanh(_ x: Float16) -> Float16 { Float16(Trigonometry.Library.hyperbolicArctangent(Double(x))) }
    }
#endif
