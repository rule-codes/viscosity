#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Viscosity

    extension Allocations {
        @Test
        func `Tagged product of kinematic viscosity and density`() {
            let kinematic = Viscosity.Kinematic.amount(3.0)
            let density = Density.amount(2.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(kinematic * density) }
        }

        @Test
        func `Tagged quotient of viscosity and density`() {
            let viscosity = Viscosity.amount(6.0)
            let density = Density.amount(2.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(viscosity / density) }
        }
    }
#endif
