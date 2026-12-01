import AdventOfCodeKit
import Foundation

public enum Input {
    public static func day(_ dayValue: Int) throws -> String {
        guard let url = Bundle.module.url(forResource: "Inputs/day\(dayValue)", withExtension: "txt") else {
            throw MissingInputError(day: dayValue)
        }
        return try String(contentsOf: url, encoding: .utf8).trimmingCharacters(in: .newlines)
    }
}
