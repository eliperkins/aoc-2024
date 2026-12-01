import AdventOfCode2026
import Testing

@Suite("Day 1") struct Day1Tests {
  @Test func part1_test() async throws {
    let result = try await Day1(input: Day1.sample).solvePart1()
    #expect(result == 186276)
  }

  @Test func part1_solution() async throws {
    let result = try await Day1(input: Input.day(1)).solvePart1()
    #expect(result == 369_234_600)
  }

  @Test func part2_test() async throws {
    let result = try await Day1(input: Day1.sample).solvePart2()
    #expect(result == 193050)
  }

  @Test func part2_solution() async throws {
    let result = try await Day1(input: Input.day(1)).solvePart2()
    #expect(result == 449_414_595)
  }
}
