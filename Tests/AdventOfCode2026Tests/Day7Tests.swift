import AdventOfCode2026
import AdventOfCodeKit
import Testing

@Suite("Day 7") struct Day7Tests {
  @Test func part1_test() async throws {
    let result = try await Day7(input: Day7.sample).solvePart1()
    #expect(result == Point(x: 10185, y: 13797))
  }

  @Test func part1_solution() async throws {
    let result = try await Day7(input: Input.day(7)).solvePart1()
    #expect(result == Point(x: 15684, y: 14878))
  }

  @Test func part2_solution() async throws {
    let result = try await Day7(input: Input.day(7)).solvePart2()
    #expect(result == Point(x: 13766, y: 10475))
  }
}
