import AdventOfCodeKit

public struct Day6: Sendable {
  public static let sample = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

  public let input: String

  public init(
    input: String? = nil
  ) {
    let inputText =
      if let input {
        input
      } else if let input = try? Input.day(6) {
        input
      } else {
        Self.sample
      }
    self.input = inputText
  }

  public func solvePart1() async throws -> Int {
    let xs: [(Int, Int)] = input.lines.flatMap { line in
      let parts = line.split(separator: "-")
      if let startString = parts.first,
        let start = Int(startString),
        let endString = parts.last
      {
        let endStrings = endString.split(separator: ",")
        let ends = endStrings.compactMap { Int($0) }
        return ends.map { (start, $0) }
      }
      return []
    }

    var pathsByIDs = [Int: [Int]]()
    for (key, value) in xs + xs.map({ ($1, $0) }) {
      pathsByIDs[key] = pathsByIDs[key, default: []] + [value]
    }

    let graph = Graph<Int>(items: pathsByIDs.keys, map: pathsByIDs)
    let results = graph.breadthFirstEccentricity()
    return results.center
  }

  public func solvePart2(matching: [Int: Point], testID: Int) async throws -> Point {
    let xs: [(Int, Int)] = input.lines.flatMap { line in
      let parts = line.split(separator: "-")
      if let startString = parts.first,
        let start = Int(startString),
        let endString = parts.last
      {
        let endStrings = endString.split(separator: ",")
        let ends = endStrings.compactMap { Int($0) }
        return ends.map { (start, $0) }
      }
      return []
    }

    var pathsByIDs = [Int: [Int]]()
    for (key, value) in xs + xs.map({ ($1, $0) }) {
      pathsByIDs[key] = pathsByIDs[key, default: []] + [value]
    }

    let graph = Graph<Int>(items: pathsByIDs.keys, map: pathsByIDs)

    let corners = pathsByIDs.filter { (key, value) in
      value.count == 2
    }.keys

    for corner in corners {
      let adjacentCorners =
        corners
        .filter { $0 != corner }
        .map { otherCorner in
          (
            id: otherCorner,
            distance: graph.breadthFirstSearch(from: corner, to: otherCorner).count - 1
          )
        }
        .sorted(by: { $0.distance < $1.distance })
        .dropLast()

      for adj in adjacentCorners {
        var local: [Int: Point] = [:]
        let ecc = graph.breadthFirstEccentricity()
        var lastRow = graph.breadthFirstSearch(from: corner, to: adj.id)
        for (i, node) in lastRow.enumerated() {
          local[node] = Point(x: i, y: 0)
        }

        for i in 1..<ecc.diameter {
          var nextRow: [Int] = []
          for (x, node) in lastRow.enumerated() {
            guard let neighbors = pathsByIDs[node] else { continue }
            for neighbor in neighbors {
              if local[neighbor] == nil {
                local[neighbor] = Point(x: x, y: i)
                nextRow.append(neighbor)
              }
            }
          }
          lastRow = nextRow
        }

        if let match1 = matching[1],
          let local1 = local[1],
          let match2 = matching[2],
          let local2 = local[2],
          let match3 = matching[3],
          let local3 = local[3]
        {
          let dx = match1.x - local1.x
          let dy = match1.y - local1.y
          if local2.x + dx == match2.x && local2.y + dy == match2.y,
            local3.x + dx == match3.x && local3.y + dy == match3.y,
            let result = local[testID]
          {
            return Point(x: result.x + dx, y: result.y + dy)
          }
        }
      }
    }

    return .zero
  }
}

extension Int: @retroactive Identifiable {
  public var id: Int {
    self
  }
}
