import Testing
import Trigonometry_Test_Support

enum `Trigonometry.Laws Tests` {}

extension `Trigonometry.Laws Tests` {
    @Suite
    struct `Every conformer keeps the laws of Trigonometry.Circular` {}

    @Suite
    struct `Every conformer keeps the laws of Trigonometry.Hyperbolic` {}

    @Suite
    struct `Every conformer keeps the laws of Trigonometry.Protocol` {}
}

extension `Trigonometry.Laws Tests`.`Every conformer keeps the laws of Trigonometry.Circular` {

    @Test
    func `Arguments and results of the circular functions are in radians`() {
        #expect(Trigonometry.Laws.radians(circular: Double.self))
        #expect(Trigonometry.Laws.radians(circular: Float.self))
    }

    @Test
    func `The inverse circular functions return principal values`() {
        #expect(Trigonometry.Laws.principal(circular: Double.self))
        #expect(Trigonometry.Laws.principal(circular: Float.self))
    }

    @Test
    func `A circular argument outside the real domain yields NaN`() {
        #expect(Trigonometry.Laws.domain(circular: Double.self))
        #expect(Trigonometry.Laws.domain(circular: Float.self))
    }

    @Test
    func `The circular functions preserve signed zero`() {
        #expect(Trigonometry.Laws.zero(circular: Double.self))
        #expect(Trigonometry.Laws.zero(circular: Float.self))
    }
}

extension `Trigonometry.Laws Tests`.`Every conformer keeps the laws of Trigonometry.Hyperbolic` {

    @Test
    func `A hyperbolic argument outside the real domain yields NaN`() {
        #expect(Trigonometry.Laws.bounds(hyperbolic: Double.self))
        #expect(Trigonometry.Laws.bounds(hyperbolic: Float.self))
    }

    @Test
    func `At the edge of a domain the result is the infinite limit`() {
        #expect(Trigonometry.Laws.limits(hyperbolic: Double.self))
        #expect(Trigonometry.Laws.limits(hyperbolic: Float.self))
    }

    @Test
    func `The hyperbolic functions preserve signed zero`() {
        #expect(Trigonometry.Laws.parity(hyperbolic: Double.self))
        #expect(Trigonometry.Laws.parity(hyperbolic: Float.self))
    }
}

extension `Trigonometry.Laws Tests`.`Every conformer keeps the laws of Trigonometry.Protocol` {

    @Test
    func `The circular and hyperbolic functions meet in the Gudermannian function`() {
        #expect(Trigonometry.Laws.gudermannian(Double.self))
        #expect(Trigonometry.Laws.gudermannian(Float.self))
    }
}

#if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
    extension `Trigonometry.Laws Tests` {
        @Suite
        struct `Float16 keeps the laws and its precision` {

            @Test
            func `Float16 keeps every law that Float and Double keep`() {
                #expect(Trigonometry.Laws.radians(circular: Float16.self))
                #expect(Trigonometry.Laws.principal(circular: Float16.self))
                #expect(Trigonometry.Laws.domain(circular: Float16.self))
                #expect(Trigonometry.Laws.zero(circular: Float16.self))
                #expect(Trigonometry.Laws.bounds(hyperbolic: Float16.self))
                #expect(Trigonometry.Laws.limits(hyperbolic: Float16.self))
                #expect(Trigonometry.Laws.parity(hyperbolic: Float16.self))
                #expect(Trigonometry.Laws.gudermannian(Float16.self))
            }

            @Test
            func `Each result is the nearest one, that of the same function in Double`() {
                func nearest(_ actual: Float16, _ exact: Double) -> Bool {
                    let expected = Float16(exact)
                    return expected.isNaN ? actual.isNaN : actual.bitPattern == expected.bitPattern
                }
                let every = (UInt16.min...UInt16.max).lazy.map { Float16(bitPattern: $0) }
                #expect(every.allSatisfy { nearest(Float16.sin($0), Double.sin(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.cos($0), Double.cos(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.tan($0), Double.tan(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.asin($0), Double.asin(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.acos($0), Double.acos(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.atan($0), Double.atan(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.sinh($0), Double.sinh(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.cosh($0), Double.cosh(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.tanh($0), Double.tanh(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.asinh($0), Double.asinh(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.acosh($0), Double.acosh(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.atanh($0), Double.atanh(Double($0))) })
                let some = Swift.stride(from: UInt16.min, to: UInt16.max, by: 251).map { Float16(bitPattern: $0) }
                #expect(some.allSatisfy { y in some.allSatisfy { nearest(Float16.atan2(y, $0), Double.atan2(Double(y), Double($0))) } })
            }
        }
    }
#endif

#if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
    extension `Trigonometry.Laws Tests` {
        @Suite
        struct `Float80 keeps the laws and its precision` {

            @Test
            func `Float80 keeps every law that Float and Double keep`() {
                #expect(Trigonometry.Laws.radians(circular: Float80.self))
                #expect(Trigonometry.Laws.principal(circular: Float80.self))
                #expect(Trigonometry.Laws.domain(circular: Float80.self))
                #expect(Trigonometry.Laws.zero(circular: Float80.self))
                #expect(Trigonometry.Laws.bounds(hyperbolic: Float80.self))
                #expect(Trigonometry.Laws.limits(hyperbolic: Float80.self))
                #expect(Trigonometry.Laws.parity(hyperbolic: Float80.self))
                #expect(Trigonometry.Laws.gudermannian(Float80.self))
            }

            @Test
            func `Each function has the precision of Float80`() {
                func expect(_ actual: Float80, _ expected: Float80) {
                    #expect((actual - expected).magnitude <= 4 * expected.ulp)
                    #expect((Float80(Double(expected)) - expected).magnitude > 4 * expected.ulp)
                }
                expect(Float80.sin(1), 0.841470984807896506652502321630)
                expect(Float80.cos(1), 0.540302305868139717400936607443)
                expect(Float80.tan(1), 1.557407724654902230506974807458)
                expect(Float80.asin(0.5), 0.523598775598298873077107230547)
                expect(Float80.acos(0.5), 1.047197551196597746154214461093)
                expect(Float80.atan(1), 0.785398163397448309615660845820)
                expect(Float80.atan2(1, 1), 0.785398163397448309615660845820)
                expect(Float80.sinh(1), 1.175201193643801456882381850596)
                expect(Float80.cosh(1), 1.543080634815243778477905620757)
                expect(Float80.tanh(1), 0.761594155955764888119458282605)
                expect(Float80.asinh(1), 0.881373587019543025232609324980)
                expect(Float80.acosh(2), 1.316957896924816708625046347308)
                expect(Float80.atanh(0.5), 0.549306144334054845697622618461)
            }
        }
    }
#endif
