import AdventOfCodeKit
import Testing

struct PointTests {
    private let origin = Point(x: 0, y: 0)

    @Test func adjacentContainsAllEightNeighbors() {
        let expected: Set = [
            Point(x: -1, y: -1), Point(x: 0, y: -1), Point(x: 1, y: -1),
            Point(x: -1, y: 0), Point(x: 1, y: 0),
            Point(x: -1, y: 1), Point(x: 0, y: 1), Point(x: 1, y: 1),
        ]
        #expect(origin.adjacent.count == 8)
        #expect(Set(origin.adjacent) == expected)
    }

    @Test func cardinalAdjacentContainsNorthEastSouthWest() {
        #expect(Array(origin.cardinalAdjacent) == [origin.north, origin.east, origin.south, origin.west])
    }

    @Test func cornersContainsDiagonalNeighbors() {
        #expect(Set(origin.corners) == [origin.northEast, origin.southEast, origin.southWest, origin.northWest])
    }
}
