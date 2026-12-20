import Testing
import W3C_WAI_ARIA

enum `W3C.WAIARIA.Pressed Tests` {}

extension `W3C.WAIARIA.Pressed Tests` {
    @Suite
    struct `The aria-pressed state` {
        @Test
        func `its attribute is named aria-pressed`() {
            #expect(W3C.WAIARIA.Pressed.name == "aria-pressed")
        }

        @Test
        func `it holds any of the three values`() {
            #expect(W3C.WAIARIA.Pressed(true).value == .true)
            #expect(W3C.WAIARIA.Pressed(false).value == .false)
            #expect(W3C.WAIARIA.Pressed(.mixed).value == .mixed)
        }
    }
}

extension `W3C.WAIARIA.Pressed Tests`.`The aria-pressed state` {
    @Test
    func `false says pressable and not pressed, which differs from an absent attribute`() {
        let absent: W3C.WAIARIA.Pressed? = nil
        let released: W3C.WAIARIA.Pressed? = W3C.WAIARIA.Pressed(false)
        #expect(released != absent)
        #expect(released?.value == .false)
        #expect(String(W3C.WAIARIA.Pressed(false).value) == "false")
    }
}
