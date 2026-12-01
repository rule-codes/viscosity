# viscosity

Use this package when a value is viscosity: how much a fluid resists flowing (dynamic). Start from `Viscosity`, a kind of quantity of swift-quantity, and make an amount with `Viscosity.amount(_:)`; it is a `Viscosity.Value<Scalar>`, a `Tagged<Viscosity, Scalar>`.

## Laws

- An amount of viscosity is stored in pascal seconds, the coherent SI unit, and is laid out exactly as its scalar.
- Its dimension is length: -1, mass: 1, time: -1 (exponents of the base dimensions).
- Amounts of viscosity add, scale and compare as swift-quantity gives every kind; they never mix with another kind, even one of the same dimension.
- `Viscosity.Kinematic` is kinematic viscosity: dynamic viscosity over density, in square metres per second, of dimension length: 2, time: -1.
- A dynamic viscosity over a density is a kinematic viscosity, and a kinematic viscosity times a density is a dynamic viscosity.
