import Testing
import W3C_WAI_ARIA

enum `W3C.WAI_ARIA.Tristate Tests` {}

extension `W3C.WAI_ARIA.Tristate Tests` {
    @Suite
    struct `Tokens` {
        @Test
        func `each value is written as its own token`() {
            #expect(String(W3C.WAI_ARIA.Tristate.true) == "true")
            #expect(String(W3C.WAI_ARIA.Tristate.false) == "false")
            #expect(String(W3C.WAI_ARIA.Tristate.mixed) == "mixed")
        }
    }

    @Suite
    struct `Boolean literals` {
        @Test
        func `a Boolean literal is the value of the same name`() {
            let pressed: W3C.WAI_ARIA.Tristate = true
            let released: W3C.WAI_ARIA.Tristate = false
            #expect(pressed == .true)
            #expect(released == .false)
        }

        @Test
        func `no Boolean literal is mixed`() {
            let pressed: W3C.WAI_ARIA.Tristate = true
            let released: W3C.WAI_ARIA.Tristate = false
            #expect(pressed != .mixed)
            #expect(released != .mixed)
        }
    }
}
