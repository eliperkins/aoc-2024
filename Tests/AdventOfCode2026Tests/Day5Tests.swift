import AdventOfCode2026
import Testing

@Suite("Day 5") struct Day5Tests {
  @Test func part1_test() async throws {
    let result = try await Day5(input: Day5.sample).solvePart1()
    #expect(result == 4268)
  }

  @Test func part1_solution() async throws {
    let result = try await Day5(input: Input.day(5)).solvePart1()
    #expect(result == 22560)
  }

  @Test func validButtons() {
    var display = Day5.MicrowaveDisplay(buttons: [.multiply(2)], displayValue: 4096)

    display.press(.multiply(2))

    #expect(display.displayValue == 8192)
    #expect(display.validButtons == [])

    display.press(.multiply(2))

    #expect(display.displayValue == 8192)
    #expect(display.validButtons == [])
  }

  @Test func part2_test() async throws {
    let result = try await Day5(input: Day5.sample).solvePart2()
    #expect(result == 35_332_647)
  }

  @Test func part2_solution() async throws {
    let result = try await Day5(input: Input.day(5)).solvePart2()
    #expect(result == 38_494_475)
  }
}
