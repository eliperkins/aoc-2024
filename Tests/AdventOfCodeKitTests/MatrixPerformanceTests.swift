#if canImport(Darwin)
    import AdventOfCodeKit
    import XCTest

    final class MatrixPerformanceTests: XCTestCase {
        private let size = 500
        private let passes = 20

        override func setUpWithError() throws {
            #if DEBUG
                throw XCTSkip(
                    "Benchmarks only measure release builds: swift test -c release --filter MatrixPerformanceTests"
                )
            #endif
        }

        private var options: XCTMeasureOptions {
            let options = XCTMeasureOptions()
            options.iterationCount = 15
            return options
        }

        func testSetValue() {
            measure(metrics: [XCTClockMetric()], options: options) {
                var matrix = Matrix(repeating: 0, width: size, height: size)
                for pass in 0..<passes {
                    for y in 0..<size {
                        for x in 0..<size {
                            matrix.set(value: x &+ y &+ pass, x: x, y: y)
                        }
                    }
                }
                XCTAssertEqual(matrix.atPosition(x: 1, y: 1), 2 + passes - 1)
            }
        }

        func testSetClosure() {
            measure(metrics: [XCTClockMetric()], options: options) {
                var matrix = Matrix(repeating: 0, width: size, height: size)
                for _ in 0..<passes {
                    for y in 0..<size {
                        for x in 0..<size {
                            matrix.set(value: { $0 &+ 1 }, x: x, y: y)
                        }
                    }
                }
                XCTAssertEqual(matrix.atPosition(x: 1, y: 1), passes)
            }
        }

        func testSetPoint() {
            measure(metrics: [XCTClockMetric()], options: options) {
                var matrix = Matrix(repeating: 0, width: size, height: size)
                for pass in 0..<passes {
                    for y in 0..<size {
                        for x in 0..<size {
                            matrix.set(value: pass, point: Point(x: x, y: y))
                        }
                    }
                }
                XCTAssertEqual(matrix.atPosition(x: 1, y: 1), passes - 1)
            }
        }

        func testReadAtPoint() {
            let matrix = Matrix(repeating: 1, width: size, height: size)
            measure(metrics: [XCTClockMetric()], options: options) {
                var sum = 0
                for _ in 0..<passes {
                    for y in 0..<size {
                        for x in 0..<size {
                            sum &+= matrix.at(point: Point(x: x, y: y)) ?? 0
                        }
                    }
                }
                XCTAssertEqual(sum, size * size * passes)
            }
        }

        func testForEachPoint() {
            let matrix = Matrix(repeating: 1, width: size, height: size)
            measure(metrics: [XCTClockMetric()], options: options) {
                var sum = 0
                for _ in 0..<passes {
                    matrix.forEachPoint { value, point in sum &+= value &+ point.x }
                }
                XCTAssertGreaterThan(sum, 0)
            }
        }

        func testFloodFill() {
            measure(metrics: [XCTClockMetric()], options: options) {
                var matrix = Matrix(repeating: 0, width: 100, height: 100)
                matrix.floodFill(from: Point(x: 0, y: 0), newValue: 1)
                XCTAssertEqual(matrix.atPosition(x: 99, y: 99), 1)
            }
        }
    }
#endif
