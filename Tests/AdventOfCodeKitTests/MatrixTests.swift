import AdventOfCodeKit
import Testing

struct MatrixTests {
    @Test func floodFillFollowsDiagonals() {
        var matrix = Matrix([
            [0, 1, 0],
            [1, 0, 1],
            [0, 1, 1],
        ])
        matrix.floodFill(from: Point(x: 0, y: 0), newValue: 2)
        #expect(
            matrix
                == Matrix([
                    [2, 1, 2],
                    [1, 2, 1],
                    [2, 1, 1],
                ])
        )
    }

    @Test func floodFillStopsAtOtherValues() {
        var matrix = Matrix([
            [0, 0, 1, 0],
            [1, 1, 1, 0],
            [0, 1, 0, 0],
        ])
        matrix.floodFill(from: Point(x: 0, y: 0), newValue: 2)
        #expect(
            matrix
                == Matrix([
                    [2, 2, 1, 0],
                    [1, 1, 1, 0],
                    [0, 1, 0, 0],
                ])
        )
    }

    @Test func setWithClosureUpdatesRowsAndColumns() {
        var matrix = Matrix([[1, 2], [3, 4]])
        matrix.set(value: { $0 * 10 }, x: 1, y: 0)
        #expect(matrix == Matrix([[1, 20], [3, 4]]))
        #expect(matrix.columns[1] == [20, 4])
    }
}
