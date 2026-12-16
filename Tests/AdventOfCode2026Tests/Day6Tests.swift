import AdventOfCode2026
import AdventOfCodeKit
import Testing

@Suite("Day 6") struct Day6Tests {
  @Test func part1_test() async throws {
    let result = try await Day6(input: Day6.sample).solvePart1()
    #expect(result == 6)
  }

  @Test func part1_solution() async throws {
    let result = try await Day6(input: Input.day(6)).solvePart1()
    #expect(result == 930)
  }

  @Test func part2_test() async throws {
    let result = try await Day6(input: Day6.sample).solvePart2(
      matching: [
        1: Point(x: 11, y: 20),
        2: Point(x: 10, y: 22),
        3: Point(x: 12, y: 20),
      ],
      testID: 7)
    #expect(result == Point(x: 12, y: 22))
  }

  @Test func part2_solution() async throws {
    let result = try await Day6(input: Input.day(6)).solvePart2(
      matching: [
        1: Point(x: 47, y: 30),
        2: Point(x: 29, y: 59),
        3: Point(x: 56, y: 35),
      ],
      testID: 2026)
    #expect(result == Point(x: 32, y: 44))
  }
}
