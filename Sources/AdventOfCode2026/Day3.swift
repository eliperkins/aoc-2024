import AdventOfCodeKit

public struct Day3: Sendable {
  public static let sample = """
    #...#
    .....
    .....
    .....
    #...#
    """

  public let input: String

  public init(
    input: String? = nil
  ) {
    let inputText =
      if let input {
        input
      } else if let input = try? Input.day(3) {
        input
      } else {
        Self.sample
      }
    self.input = inputText
  }

  public func solvePart1() async throws -> Int {
    let matrix = Matrix(string: input)
    var squares = 0
    matrix.forEachPoint { char, p1 in
      if char == "#" {
        let p2XIndices = matrix.rows[p1.y][(p1.x + 1)...].indices(of: "#")
        for range in p2XIndices.ranges {
          for x in range {
            let p2 = Point(x: x, y: p1.y)
            let d = p1.x - p2.x
            let p3 = Point(x: p2.x, y: p2.y + d)
            let p4 = Point(x: p1.x, y: p1.y + d)
            if matrix.at(point: p2) == "#"
              && matrix.at(point: p3) == "#"
              && matrix.at(point: p4) == "#"
            {
              squares += 1
            }
          }
        }
      }
    }
    return squares
  }

  public func solvePart2() async throws -> Int {
    let matrix = Matrix(string: input)
    var squares = 0
    matrix.forEachPoint { char, p1 in
      if char == "#" {
        for p2Y in (p1.y...matrix.rows.count) {
          let dy = p2Y - p1.y
          for p2X in ((p1.x + 1)...matrix.columns.count) {
            let dx = p2X - p1.x
            let p2 = Point(x: p2X, y: p2Y)
            let p3 = Point(x: p2.x - dy, y: p2.y + dx)
            let p4 = Point(x: p3.x - dx, y: p3.y - dy)

            // there's an optimization here to stop checking points in an axis
            // if p3 or p4 would be placed outside the matrix...

            if matrix.at(point: p2) == "#"
              && matrix.at(point: p3) == "#"
              && matrix.at(point: p4) == "#"
            {
              squares += 1
            }
          }
        }
      }
    }
    return squares
  }
}
