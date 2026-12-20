public import W3C

extension W3C.WAIARIA {
    @frozen public struct Pressed: Sendable, Hashable {
        public var value: W3C.WAIARIA.Tristate

        public init(_ value: W3C.WAIARIA.Tristate) {
            self.value = value
        }
    }
}

extension W3C.WAIARIA.Pressed {
    public static let name: String = "aria-pressed"
}
