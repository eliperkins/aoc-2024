import AdventOfCodeKit
import Algorithms

public struct Day4: Sendable {
  public static let sample = """
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """

  public let input: String

  public enum Color: Character, CaseIterable, CustomDebugStringConvertible {
    case red = "r"
    case orange = "o"
    case yellow = "y"
    case green = "g"
    case blue = "b"
    case violet = "v"

    public var debugDescription: String {
      return String(describing: rawValue)
    }

    static func illegibleAlike<C: Collection>(_ lhs: C, _ rhs: C) -> Bool
    where C.Element == Color? {
      for (l, r) in zip(lhs, rhs) {
        if l != nil && r != nil && l != r {
          return false
        }
      }
      return true
    }
  }

  public static func barcodeInstructions(_ input: String) -> String {
    let incompleteBarcode = input.map(Color.init)
    for i in 1...incompleteBarcode.count {
      let chunks = incompleteBarcode.chunks(ofCount: i)
      guard var proposedMatch = chunks.first else { return input }
      var allMatch = true
      chunkLoop: for chunk in chunks.dropFirst() {
        if chunk == proposedMatch {
          continue
        }

        if proposedMatch.contains(nil) {
          for (j, k) in zip(proposedMatch.indices, chunk.indices) {
            if proposedMatch[j] == nil && chunk[k] != nil {
              proposedMatch[j] = chunk[k]
            } else if chunk[k] != nil && proposedMatch[j] != chunk[k] {
              allMatch = false
              break chunkLoop
            }
          }
        } else {
          if !Color.illegibleAlike(proposedMatch.prefix(chunk.count), chunk) {
            allMatch = false
            break chunkLoop
          }
        }
      }

      if allMatch {
        return String(proposedMatch.map { $0?.rawValue ?? "?" })
      }
    }
    return input
  }

  public init(
    input: String? = nil
  ) {
    let inputText =
      if let input {
        input
      } else if let input = try? Input.day(4) {
        input
      } else {
        Self.sample
      }
    self.input = inputText
  }

  public func solvePart1() async throws -> Int {
    input
      .lines
      .map(Self.barcodeInstructions)
      .map(\.count)
      .reduce(0, +)
  }

  public func solvePart2() async throws -> Int {
    Self.barcodeInstructions(
      input
        .lines
        .joined()
    )
    .count
  }
}
