import Testing
import W3C_WAI_ARIA

enum `W3C.WAI_ARIA.Pressed Tests` {}

extension `W3C.WAI_ARIA.Pressed Tests` {
    @Suite
    struct `The aria-pressed state` {
        @Test
        func `its attribute is named aria-pressed`() {
            #expect(W3C.WAI_ARIA.Pressed.name == "aria-pressed")
        }

        @Test
        func `it holds any of the three values`() {
            #expect(W3C.WAI_ARIA.Pressed(true).value == .true)
            #expect(W3C.WAI_ARIA.Pressed(false).value == .false)
            #expect(W3C.WAI_ARIA.Pressed(.mixed).value == .mixed)
        }
    }
}

extension `W3C.WAI_ARIA.Pressed Tests`.`The aria-pressed state` {
    @Test
    func `false says pressable and not pressed, which differs from an absent attribute`() {
        let absent: W3C.WAI_ARIA.Pressed? = nil
        let released: W3C.WAI_ARIA.Pressed? = W3C.WAI_ARIA.Pressed(false)
        #expect(released != absent)
        #expect(released?.value == .false)
        #expect(String(W3C.WAI_ARIA.Pressed(false).value) == "false")
    }
}
