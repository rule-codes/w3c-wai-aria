public import W3C

extension W3C.WAIARIA {
    @frozen public enum Tristate: Hashable {
        case `true`
        case `false`
        case mixed
    }
}
