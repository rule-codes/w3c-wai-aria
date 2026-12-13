public import W3C

extension W3C.WAI_ARIA.Tristate: ExpressibleByBooleanLiteral {
    public init(booleanLiteral value: BooleanLiteralType) {
        self = value ? .true : .false
    }
}
