#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C
    import W3C_WAI_ARIA

    extension Allocations {
        @Test
        func `W3C.WAI_ARIA.Tristate.init(booleanLiteral:) makes no allocation`() {
            Self.record("W3C.WAI_ARIA.Tristate.init(booleanLiteral:)", expected: 0) {
                Benchmark.consume(W3C.WAI_ARIA.Tristate(booleanLiteral: true))
            }
        }
    }
#endif
