import AdventOfCode2026
import Testing

@Suite("Day 2") struct Day2Tests {

  @Test(
    arguments: [
      (input: Day2.sample, value: 16),
      (input: Day2.sample2, value: 11),
      (input: Day2.sample3, value: 30),
      (input: Day2.sample4, value: 35),
    ])
  func part1_test(input: String, value: Int) async throws {
    let result = try await Day2(input: input).solvePart1()
    #expect(result == value)
  }

  @Test func part1_solution() async throws {
    let result = try await Day2(input: Input.day(2)).solvePart1()
    #expect(result == 3865)
  }

  @Test(
    arguments: [
      (input: "rybryb", value: 32),
      (input: "vrvbvg", value: 33),
      (input: "groovyyoyo", value: 55),
      (input: "roygbvroygbvroygbv", value: 103),
    ])
  func part2_test(input: String, value: Int) async throws {
    let result = try await Day2(input: input).solvePart2()
    #expect(result == value)
  }

  @Test func part2_solution() async throws {
    let result = try await Day2(input: Input.day(2)).solvePart2()
    #expect(result == 6271)
  }
}
