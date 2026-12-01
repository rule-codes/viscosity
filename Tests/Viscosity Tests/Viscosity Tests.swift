import Testing
import Viscosity

enum `Viscosity Tests` {}

extension `Viscosity Tests` {
    @Suite struct `Viscosity is a kind of quantity in pascal seconds` {
        @Test func `Its dimension is length: -1, mass: 1, time: -1`() {
            #expect(Viscosity.dimension == Quantity.Dimension(length: -1, mass: 1, time: -1))
        }

        @Test func `An amount given in pascal seconds keeps its scalar`() {
            #expect(Viscosity.amount(2.5).underlying == 2.5)
        }
    }

    @Suite struct `A kinematic viscosity is a viscosity over a density` {
        @Test func `Its dimension balances`() {
            #expect(Viscosity.Kinematic.dimension == Viscosity.dimension / Density.dimension)
        }

        @Test func `A viscosity over a density, and back`() {
            let kinematic = Viscosity.amount(6.0) / Density.amount(2.0)
            #expect(kinematic == Viscosity.Kinematic.amount(3.0))
            #expect(kinematic * Density.amount(2.0) == Viscosity.amount(6.0))
        }
    }
}
