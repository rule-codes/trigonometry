#if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
    import Trigonometry_Shims

    extension Swift::Float80: Trigonometry.`Protocol` {
        public static func sin(_ x: Float80) -> Float80 { trigonometry_sinl(x) }
        public static func cos(_ x: Float80) -> Float80 { trigonometry_cosl(x) }
        public static func tan(_ x: Float80) -> Float80 { trigonometry_tanl(x) }
        public static func asin(_ x: Float80) -> Float80 { trigonometry_asinl(x) }
        public static func acos(_ x: Float80) -> Float80 { trigonometry_acosl(x) }
        public static func atan(_ x: Float80) -> Float80 { trigonometry_atanl(x) }
        public static func atan2(_ y: Float80, _ x: Float80) -> Float80 { trigonometry_atan2l(y, x) }
        public static func sinh(_ x: Float80) -> Float80 { trigonometry_sinhl(x) }
        public static func cosh(_ x: Float80) -> Float80 { trigonometry_coshl(x) }
        public static func tanh(_ x: Float80) -> Float80 { trigonometry_tanhl(x) }
        public static func asinh(_ x: Float80) -> Float80 { trigonometry_asinhl(x) }
        public static func acosh(_ x: Float80) -> Float80 { trigonometry_acoshl(x) }
        public static func atanh(_ x: Float80) -> Float80 { trigonometry_atanhl(x) }
    }
#endif
