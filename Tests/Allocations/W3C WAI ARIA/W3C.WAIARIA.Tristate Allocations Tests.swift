#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C
    import W3C_WAI_ARIA

    extension Allocations {
        @Test
        func `W3C.WAIARIA.Tristate.init(booleanLiteral:) makes no allocation`() {
            Self.record("W3C.WAIARIA.Tristate.init(booleanLiteral:)", expected: 0) {
                Benchmark.consume(W3C.WAIARIA.Tristate(booleanLiteral: true))
            }
        }
    }
#endif
