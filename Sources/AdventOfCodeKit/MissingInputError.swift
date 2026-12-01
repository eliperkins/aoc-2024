public struct MissingInputError: Error, CustomStringConvertible {
    public let day: Int

    public init(day: Int) {
        self.day = day
    }

    public var description: String {
        "Missing Inputs/day\(day).txt. Run Scripts/download.sh to fetch it."
    }
}
