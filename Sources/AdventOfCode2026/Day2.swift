import AdventOfCodeKit

public struct Day2: Sendable {
  public static let sample = "obbvb"
  public static let sample2 = "roygbv"
  public static let sample3 = "vbgyor"
  public static let sample4 = "vvvvvv"

  public let input: String

  enum Position: CaseIterable, CustomDebugStringConvertible {
    case r
    case o
    case y
    case g
    case b
    case v

    init?(rawValue: Character) {
      switch rawValue {
      case "r":
        self = .r
      case "o":
        self = .o
      case "y":
        self = .y
      case "g":
        self = .g
      case "b":
        self = .b
      case "v":
        self = .v
      default:
        return nil
      }
    }

    var index: Int {
      switch self {
      case .r:
        return 1
      case .o:
        return 2
      case .y:
        return 3
      case .g:
        return 4
      case .b:
        return 5
      case .v:
        return 6
      }
    }

    func distance(to position: Position) -> Int {
      if self == position {
        return Position.allCases.count
      } else if self.index < position.index {
        return position.index - self.index
      } else {
        return Position.allCases.count - self.index + position.index
      }
    }

    var debugDescription: String {
      switch self {
      case .r:
        return "r"
      case .o:
        return "o"
      case .y:
        return "y"
      case .g:
        return "g"
      case .b:
        return "b"
      case .v:
        return "v"
      }
    }
  }

  let instructions: [Position]

  public init(
    input: String? = nil
  ) {
    let inputText =
      if let input {
        input
      } else if let input = try? Input.day(2) {
        input
      } else {
        Self.sample
      }
    self.input = inputText
    self.instructions = inputText.map { Position(rawValue: $0)! }
  }

  public func solvePart1() async throws -> Int {
    var currentPosition = Position.r
    var count = 0
    for position in instructions {
      count += currentPosition.distance(to: position)
      currentPosition = position
    }
    return count
  }

  public func solvePart2() async throws -> Int {
    var currentPosition = Position.r
    var count = 0
    var counts = Dictionary(grouping: instructions, by: { $0 })

    while !counts.isEmpty {
      guard
        let max = counts.keys
          .max(by: { currentPosition.distance(to: $0) < currentPosition.distance(to: $1) }),
        let values = counts[max]
      else {
        break
      }

      count += currentPosition.distance(to: max)
      currentPosition = max
      if values.count > 1 {
        count += Position.allCases.count * (values.count - 1)
      }
      counts[max] = nil
    }

    return count
  }
}
