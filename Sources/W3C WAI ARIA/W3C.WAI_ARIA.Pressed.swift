public import W3C

extension W3C.WAI_ARIA {
    @frozen public struct Pressed: Sendable, Hashable {
        public var value: W3C.WAI_ARIA.Tristate

        public init(_ value: W3C.WAI_ARIA.Tristate) {
            self.value = value
        }
    }
}

extension W3C.WAI_ARIA.Pressed {
    public static let name: String = "aria-pressed"
}
