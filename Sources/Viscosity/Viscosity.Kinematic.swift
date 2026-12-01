extension Viscosity {
    /// Kinematic viscosity: dynamic viscosity over density, stored in square metres per second.
    public enum Kinematic {}
}

extension Viscosity.Kinematic: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, time: -1) }
}

extension Viscosity.Kinematic {
    /// An amount of this kind, its scalar in square metres per second.
    public typealias Value<Scalar> = Tagged<Viscosity.Kinematic, Scalar>
}
