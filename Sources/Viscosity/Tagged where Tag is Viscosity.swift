public import Quantity

extension Tagged::Tagged where Tag == Viscosity, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Density.Value<Underlying>) -> Viscosity.Kinematic.Value<Underlying> {
        Viscosity.Kinematic.amount(lhs.underlying / rhs.underlying)
    }
}
