public import Quantity

extension Tagged::Tagged where Tag == Viscosity.Kinematic, Underlying: Numeric {
    /// The dynamic viscosity of a fluid of this kinematic viscosity and density `rhs`.
    @inlinable
    public static func * (lhs: Self, rhs: Density.Value<Underlying>) -> Viscosity.Value<Underlying> {
        Viscosity.amount(lhs.underlying * rhs.underlying)
    }
}
