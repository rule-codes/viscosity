extension Viscosity {
    @frozen public enum Kinematic {}
}

extension Viscosity.Kinematic: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, time: -1) }
}

extension Viscosity.Kinematic {
    public typealias Value<Scalar> = Tagged<Viscosity.Kinematic, Scalar>
}
