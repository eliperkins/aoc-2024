import AdventOfCodeKit
import Algorithms

public struct Day1: Sendable {
  public static let sample = """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """

  public let input: String

  private let ids: [Int]
  private let countsByID: [Int: Int]

  public init(
    input: String? = nil
  ) {
    let inputText =
      if let input {
        input
      } else if let input = try? Input.day(1) {
        input
      } else {
        Self.sample
      }
    self.input = inputText
    self.ids = inputText.lines.compactMap { Int($0) }
    self.countsByID = Dictionary(grouping: inputText.lines.compactMap { Int($0) }, by: { $0 })
      .mapValues { $0.count }
  }

  public func solvePart1() async throws -> Int {
    countsByID
      .max(count: 3, sortedBy: { (lhs, rhs) in lhs.value < rhs.value })
      .map { $0.key }
      .reduce(1, *)
  }

  public func solvePart2() async throws -> Int {
    countsByID
      .min(count: 3, sortedBy: { (lhs, rhs) in lhs.value < rhs.value })
      .map { $0.key }
      .reduce(1, *)
  }
}
