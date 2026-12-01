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
