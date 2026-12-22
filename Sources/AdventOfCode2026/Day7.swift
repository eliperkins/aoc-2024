import AdventOfCodeKit
import RegexBuilder

public struct Day7: Sendable {
  public static let sample = """
    A is at 10606,13707
    B is +17,-161 from A
    C is -91,+60 from D
    E is at 10379,13888
    G is +0,-0 from H
    SHOVEL is between F and C
    F is at 9960,13817
    D is between E and B
    """

  public let input: String

  public enum Constraint: Sendable {
    case isAt(Point)
    case isFrom(Int, Int, String)
    case isBetween(String, String)
    case isReflection(of: String, through: String)
  }

  private let constraints: [String: [Constraint]]

  public init(
    input: String? = nil
  ) {
    let inputText =
      if let input {
        input
      } else if let input = try? Input.day(7) {
        input
      } else {
        Self.sample
      }
    self.input = inputText

    let isFrom = Regex {
      Capture {
        OneOrMore(.word)
      }
      " is "
      Capture {
        ChoiceOf {
          "+"
          "-"
        }
        OneOrMore(.digit)
      }
      ","
      Capture {
        ChoiceOf {
          "+"
          "-"
        }
        OneOrMore(.digit)
      }
      " from "
      Capture {
        OneOrMore(.word)
      }
    }

    let isBetween = Regex {
      Capture {
        OneOrMore(.word)
      }
      " is between "
      Capture {
        OneOrMore(.word)
      }
      " and "
      Capture {
        OneOrMore(.word)
      }
    }

    let isAt = Regex {
      Capture {
        OneOrMore(.word)
      }
      " is at "
      Capture {
        OneOrMore(.digit)
      }
      ","
      Capture {
        OneOrMore(.digit)
      }
    }

    var constraintsByID: [String: [Constraint]] = [:]
    for line in inputText.lines {
      if let match = line.firstMatch(of: isAt) {
        let (_, idString, xString, yString) = match.output
        let id = String(idString)
        guard let x = Int(xString), let y = Int(yString) else {
          fatalError("Malformed coordinates: \(xString),\(yString)")
        }
        var constraints = constraintsByID[id, default: []]
        constraints.append(.isAt(Point(x: x, y: y)))
        constraintsByID[id] = constraints
      } else if let match = line.firstMatch(of: isFrom) {
        let (_, idString, xString, yString, comparisonID) = match.output
        let id = String(idString)
        guard let x = Int(xString), let y = Int(yString) else {
          fatalError("Malformed coordinates: \(xString),\(yString)")
        }
        var constraints = constraintsByID[id, default: []]
        constraints.append(.isFrom(x, y, String(comparisonID)))
        constraintsByID[id] = constraints
      } else if let match = line.firstMatch(of: isBetween) {
        let (_, idString, lhsID, rhsID) = match.output
        let id = String(idString)
        var constraints = constraintsByID[id, default: []]
        constraints.append(.isBetween(String(lhsID), String(rhsID)))
        constraintsByID[id] = constraints
      } else {
        fatalError("Malformed line: \(line)")
      }
    }
    self.constraints = constraintsByID
  }

  public func solvePart1() async throws -> Point {
    var solutionConstraints = constraints
    func solve(id: String) -> Point {
      guard let idConstraints = solutionConstraints[id] else {
        fatalError("Missing ID in constraints: \(id)")
      }

      for idConstraint in idConstraints {
        switch idConstraint {
        case .isAt(let point): return point
        case .isBetween(let lhs, let rhs):
          let lhsPoint = solve(id: lhs)
          let rhsPoint = solve(id: rhs)
          let point = Point(
            x: lhsPoint.x + ((rhsPoint.x - lhsPoint.x) / 2),
            y: lhsPoint.y + ((rhsPoint.y - lhsPoint.y) / 2)
          )
          solutionConstraints[id] = [.isAt(point)]
          return point
        case .isFrom(let dx, let dy, let comparisonID):
          let comparisonPoint = solve(id: comparisonID)
          let point = Point(
            x: comparisonPoint.x + dx,
            y: comparisonPoint.y + dy
          )
          solutionConstraints[id] = [.isAt(point)]
          return point
        case .isReflection:
          continue
        }
      }
      return .zero
    }

    return solve(id: "SHOVEL")
  }

  public func solvePart2() async throws -> Point {
    var solutionConstraints = constraints
    var resolved = [String: Point]()
    var inProgress = Set<String>()

    for (id, constraints) in solutionConstraints {
      for constraint in constraints {
        switch constraint {
        case .isAt(let point):
          resolved[id] = point
        case .isBetween(let lhsID, let rhsID):
          solutionConstraints[lhsID, default: []].append(
            .isReflection(of: rhsID, through: id)
          )
          solutionConstraints[rhsID, default: []].append(
            .isReflection(of: lhsID, through: id)
          )
        case .isFrom(let dx, let dy, let comparisonID):
          solutionConstraints[comparisonID, default: []]
            .append(.isFrom(-dx, -dy, id))
        case .isReflection:
          continue
        }
      }
    }

    for (_, constraints) in solutionConstraints {
      var endOpposite: [String: String] = [:]

      for constraint in constraints {
        switch constraint {
        case .isBetween(let lhsID, let rhsID):
          if let lhs = endOpposite[lhsID] {
            solutionConstraints[lhs, default: []].append(
              .isFrom(0, 0, rhsID)
            )
            solutionConstraints[rhsID, default: []].append(
              .isFrom(0, 0, lhs)
            )
          } else {
            endOpposite[lhsID] = rhsID
          }
          if let rhs = endOpposite[rhsID] {
            solutionConstraints[rhs, default: []].append(
              .isFrom(0, 0, lhsID)
            )
            solutionConstraints[lhsID, default: []].append(
              .isFrom(0, 0, rhs)
            )
          } else {
            endOpposite[rhsID] = lhsID
          }
        case .isFrom:
          continue
        case .isReflection:
          continue
        case .isAt:
          continue
        }
      }
    }

    func offsets(from id: String) -> [String: Point] {
      var found: [String: Point] = [id: .zero]
      var toVisit = [id]

      while let current = toVisit.popLast() {
        guard let currentOffset = found[current] else { continue }

        for constraint in solutionConstraints[current, default: []] {
          guard case .isFrom(let dx, let dy, let comparisonID) = constraint else { continue }
          guard found[comparisonID] == nil else { continue }

          found[comparisonID] = Point(x: currentOffset.x - dx, y: currentOffset.y - dy)
          toVisit.append(comparisonID)
        }
      }

      return found
    }

    let segments: [(middle: String, lhs: String, rhs: String)] =
      constraints
      .flatMap { (id, constraints) in
        constraints.compactMap {
          guard case .isBetween(let lhs, let rhs) = $0 else { return nil }
          return (middle: id, lhs: lhs, rhs: rhs)
        }
      }

    for lhsSegment in segments {
      let nearLhs = offsets(from: lhsSegment.lhs)
      let nearRhs = offsets(from: lhsSegment.rhs)

      for rhsSegment in segments where rhsSegment.middle != lhsSegment.middle {
        if let lhsMove = nearLhs[rhsSegment.lhs], let rhsMove = nearRhs[rhsSegment.rhs] {
          let dx = (lhsMove.x + rhsMove.x) / 2
          let dy = (lhsMove.y + rhsMove.y) / 2

          solutionConstraints[rhsSegment.middle, default: []].append(
            .isFrom(dx, dy, lhsSegment.middle)
          )
        }

        if let lhsMove = nearLhs[rhsSegment.rhs], let rhsMove = nearRhs[rhsSegment.lhs] {
          let dx = (lhsMove.x + rhsMove.x) / 2
          let dy = (lhsMove.y + rhsMove.y) / 2

          solutionConstraints[rhsSegment.middle, default: []].append(
            .isFrom(dx, dy, lhsSegment.middle)
          )
        }
      }
    }

    func solve(id: String) -> Point? {
      if let resolution = resolved[id] {
        return resolution
      }

      if inProgress.contains(id) {
        return nil
      }

      guard let idConstraints = solutionConstraints[id] else {
        return nil
      }

      inProgress.insert(id)
      defer { inProgress.remove(id) }

      for idConstraint in idConstraints {
        switch idConstraint {
        case .isAt(let point):
          resolved[id] = point
          return point
        case .isBetween(let lhs, let rhs):
          if let lhsPoint = solve(id: lhs), let rhsPoint = solve(id: rhs) {
            let point = Point(
              x: lhsPoint.x + ((rhsPoint.x - lhsPoint.x) / 2),
              y: lhsPoint.y + ((rhsPoint.y - lhsPoint.y) / 2)
            )
            resolved[id] = point
            return point
          }
        case .isFrom(let dx, let dy, let comparisonID):
          if let comparisonPoint = solve(id: comparisonID) {
            let point = Point(
              x: comparisonPoint.x + dx,
              y: comparisonPoint.y + dy
            )
            resolved[id] = point
            return point
          }
        case .isReflection(let of, let through):
          if let ofPoint = solve(id: of), let throughPoint = solve(id: through) {
            let dx = throughPoint.x - ofPoint.x
            let dy = throughPoint.y - ofPoint.y
            let point = Point(x: throughPoint.x + dx, y: throughPoint.y + dy)
            resolved[id] = point
            return point
          }
        }
      }

      return nil
    }

    return solve(id: "X") ?? .zero
  }
}
