import Testing
import Trigonometry_Test_Support

enum `Trigonometry.Laws Tests` {}

extension `Trigonometry.Laws Tests` {
    @Suite
    struct `Every conformer keeps the laws of Trigonometry.Circular` {}

    @Suite
    struct `Every conformer keeps the laws of Trigonometry.Hyperbolic` {}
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
        #expect(Trigonometry.Laws.domain(hyperbolic: Double.self))
        #expect(Trigonometry.Laws.domain(hyperbolic: Float.self))
    }

    @Test
    func `At the edge of a domain the result is the infinite limit`() {
        #expect(Trigonometry.Laws.limits(hyperbolic: Double.self))
        #expect(Trigonometry.Laws.limits(hyperbolic: Float.self))
    }

    @Test
    func `The hyperbolic functions preserve signed zero`() {
        #expect(Trigonometry.Laws.zero(hyperbolic: Double.self))
        #expect(Trigonometry.Laws.zero(hyperbolic: Float.self))
    }
}
