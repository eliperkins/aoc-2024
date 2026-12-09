import AdventOfCode2026
import Testing

@Suite("Day 4") struct Day4Tests {
  @Test(arguments: [
    (input: "rgbrgbrgbr", expected: 3),
    (input: "?rv", expected: 2),
    (input: "o??v???y", expected: 5),
    (input: "??bg?v??", expected: 4),
    (input: "??b?????", expected: 1),
    (input: "???", expected: 1),
  ])
  func part1_test_lines(input: String, expected: Int) {
    let result = Day4.barcodeInstructions(input)
    #expect(result.count == expected)
  }

  @Test func part1_test() async throws {
    let result = try await Day4(input: Day4.sample).solvePart1()
    #expect(result == 16)
  }

  @Test func part1_solution() async throws {
    let result = try await Day4(input: Input.day(4)).solvePart1()
    #expect(result == 8132)
  }

  @Test func part2_test() async throws {
    let result = try await Day4(
      input: """
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
        """
    ).solvePart2()
    #expect(result == 16)
  }

  @Test func part2_solution() async throws {
    let result = try await Day4(input: Input.day(4)).solvePart2()
    #expect(result == 1642)
  }
}
