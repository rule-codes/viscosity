public import Quantity

extension Tagged::Tagged where Tag == Viscosity, Underlying: FloatingPoint {
    /// The kinematic viscosity of a fluid of this viscosity and density `rhs`.
    @inlinable
    public static func / (lhs: Self, rhs: Density.Value<Underlying>) -> Viscosity.Kinematic.Value<Underlying> {
        Viscosity.Kinematic.amount(lhs.underlying / rhs.underlying)
    }
}
