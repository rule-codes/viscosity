/// Viscosity: how much a fluid resists flowing (dynamic), stored in pascal seconds.
public enum Viscosity {}

extension Viscosity: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, mass: 1, time: -1) }
}

extension Viscosity {
    /// An amount of viscosity, its scalar in pascal seconds.
    public typealias Value<Scalar> = Tagged<Viscosity, Scalar>
}
