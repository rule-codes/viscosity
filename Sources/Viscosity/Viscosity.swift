@frozen public enum Viscosity {}

extension Viscosity: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, mass: 1, time: -1) }
}

extension Viscosity {
    public typealias Value<Scalar> = Tagged<Viscosity, Scalar>
}
