# w3c-wai-aria

Use this package when you write or read WAI-ARIA attributes: the states and properties of Accessible Rich Internet Applications (WAI-ARIA) 1.2, W3C Recommendation of 6 June 2023, and the value types they take. It follows section 6 of that document, Supported States and Properties, and holds two things so far: the value type `W3C_WAI_ARIA.Tristate` (section 6.2.4, Value) and the state `W3C_WAI_ARIA.Pressed` (`aria-pressed`, a widget attribute, defined in section 6.7). `String(_:)` gives a tristate's token, and `W3C_WAI_ARIA.Pressed.name` the attribute's name.

## Laws

- A tristate is `true`, `false` or `mixed`, and its token is that word in lower case.
- The specification's fourth value, `undefined`, is the attribute being absent. It is an optional `Tristate` or no attribute at all, never a case and never the text `undefined`.
- A Boolean literal is a tristate: `true` is `.true` and `false` is `.false`. Nothing but `.mixed` gives `mixed`.
- For `aria-pressed`, `false` says the element can be pressed and is not, which differs from the attribute being absent: an element without it is not a toggle button.
