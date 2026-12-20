public import W3C

extension String {
    public init(_ tristate: W3C.WAIARIA.Tristate) {
        switch tristate {
        case .true:
            self = "true"

        case .false:
            self = "false"

        case .mixed:
            self = "mixed"
        }
    }
}
