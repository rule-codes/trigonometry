# trigonometry

Use this package when generic code needs the circular or hyperbolic functions of a floating-point scalar without choosing a math library: constrain to Trigonometry.Circular, Trigonometry.Hyperbolic, or both at once with Trigonometry.Protocol, and let the scalar type supply the implementation.

Class: atom.

## Products

- `Trigonometry` (library)
- `Trigonometry Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Trigonometry

- `Trigonometry` (enum)
- `Trigonometry.Circular` (protocol)
- `Trigonometry.Hyperbolic` (protocol)
- `Trigonometry.Protocol` (protocol)

## Laws

- `Trigonometry.Laws.bounds(hyperbolic:)`
- `Trigonometry.Laws.domain(circular:)`
- `Trigonometry.Laws.gudermannian(_:within:)`
- `Trigonometry.Laws.limits(hyperbolic:)`
- `Trigonometry.Laws.parity(hyperbolic:)`
- `Trigonometry.Laws.principal(circular:within:)`
- `Trigonometry.Laws.radians(circular:within:)`
- `Trigonometry.Laws.zero(circular:within:)`
