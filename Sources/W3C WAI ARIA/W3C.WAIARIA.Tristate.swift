public import W3C

extension W3C.WAIARIA {
    @frozen public enum Tristate: Sendable, Hashable {
        case `true`
        case `false`
        case mixed
    }
}
