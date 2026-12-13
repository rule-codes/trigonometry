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
        #if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
            #expect(Trigonometry.Laws.radians(circular: Float16.self))
        #endif
    }

    @Test
    func `The inverse circular functions return principal values`() {
        #expect(Trigonometry.Laws.principal(circular: Double.self))
        #expect(Trigonometry.Laws.principal(circular: Float.self))
        #if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
            #expect(Trigonometry.Laws.principal(circular: Float16.self))
        #endif
    }

    @Test
    func `A circular argument outside the real domain yields NaN`() {
        #expect(Trigonometry.Laws.domain(circular: Double.self))
        #expect(Trigonometry.Laws.domain(circular: Float.self))
        #if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
            #expect(Trigonometry.Laws.domain(circular: Float16.self))
        #endif
    }

    @Test
    func `The circular functions preserve signed zero`() {
        #expect(Trigonometry.Laws.zero(circular: Double.self))
        #expect(Trigonometry.Laws.zero(circular: Float.self))
        #if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
            #expect(Trigonometry.Laws.zero(circular: Float16.self))
        #endif
    }
}

extension `Trigonometry.Laws Tests`.`Every conformer keeps the laws of Trigonometry.Hyperbolic` {

    @Test
    func `A hyperbolic argument outside the real domain yields NaN`() {
        #expect(Trigonometry.Laws.bounds(hyperbolic: Double.self))
        #expect(Trigonometry.Laws.bounds(hyperbolic: Float.self))
        #if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
            #expect(Trigonometry.Laws.bounds(hyperbolic: Float16.self))
        #endif
    }

    @Test
    func `At the edge of a domain the result is the infinite limit`() {
        #expect(Trigonometry.Laws.limits(hyperbolic: Double.self))
        #expect(Trigonometry.Laws.limits(hyperbolic: Float.self))
        #if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
            #expect(Trigonometry.Laws.limits(hyperbolic: Float16.self))
        #endif
    }

    @Test
    func `The hyperbolic functions preserve signed zero`() {
        #expect(Trigonometry.Laws.parity(hyperbolic: Double.self))
        #expect(Trigonometry.Laws.parity(hyperbolic: Float.self))
        #if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
            #expect(Trigonometry.Laws.parity(hyperbolic: Float16.self))
        #endif
    }
}

extension `Trigonometry.Laws Tests`.`Every conformer keeps the laws of Trigonometry.Protocol` {

    @Test
    func `The circular and hyperbolic functions meet in the Gudermannian function`() {
        #expect(Trigonometry.Laws.gudermannian(Double.self))
        #expect(Trigonometry.Laws.gudermannian(Float.self))
        #if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
            #expect(Trigonometry.Laws.gudermannian(Float16.self))
        #endif
    }
}
