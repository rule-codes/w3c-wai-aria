import Testing
import W3C_WAI_ARIA

enum `W3C.WAIARIA.Tristate Tests` {}

extension `W3C.WAIARIA.Tristate Tests` {
    @Suite
    struct `Tokens` {
        @Test
        func `each value is written as its own token`() {
            #expect(String(W3C.WAIARIA.Tristate.true) == "true")
            #expect(String(W3C.WAIARIA.Tristate.false) == "false")
            #expect(String(W3C.WAIARIA.Tristate.mixed) == "mixed")
        }
    }

    @Suite
    struct `Boolean literals` {
        @Test
        func `a Boolean literal is the value of the same name`() {
            let pressed: W3C.WAIARIA.Tristate = true
            let released: W3C.WAIARIA.Tristate = false
            #expect(pressed == .true)
            #expect(released == .false)
        }

        @Test
        func `no Boolean literal is mixed`() {
            let pressed: W3C.WAIARIA.Tristate = true
            let released: W3C.WAIARIA.Tristate = false
            #expect(pressed != .mixed)
            #expect(released != .mixed)
        }
    }
}

extension `W3C.WAIARIA.Tristate Tests` {
    @Suite
    struct `The undefined value` {
        private static func values(_ tristate: W3C.WAIARIA.Tristate) -> [W3C.WAIARIA.Tristate] {
            switch tristate {
            case .true, .false, .mixed: [.true, .false, .mixed]
            }
        }

        @Test
        func `undefined is the attribute being absent, never a value or its text`() {
            let absent: W3C.WAIARIA.Tristate? = nil
            #expect(absent == nil)
            for value in Self.values(.mixed) {
                #expect(String(value) != "undefined")
                #expect(Optional(value) != absent)
            }
        }
    }
}
