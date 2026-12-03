import AdventOfCode2026
import Testing

@Suite("Day 3") struct Day3Tests {
  @Test(arguments: [
    """
    #...#
    .....
    .....
    .....
    #...#
    """,
    """
    .#..#
    .....
    .....
    .#..#
    .....
    """,
    """
    .....
    .....
    .##..
    .##..
    .....
    """,
    """
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """,
  ])
  func part1_test_one_square(input: String) async throws {
    let result = try await Day3(input: input).solvePart1()
    #expect(result == 1)
  }

  @Test func part1_test_five_squares() async throws {
    let input = """
      #.#.#
      .....
      #.#.#
      .....
      #.#.#
      """
    let result = try await Day3(input: input).solvePart1()
    #expect(result == 5)
  }

  @Test func part1_test_thirty_squares() async throws {
    let input = """
      #####
      #####
      #####
      #####
      #####
      """
    let result = try await Day3(input: input).solvePart1()
    #expect(result == 30)
  }

  @Test func part1_solution() async throws {
    let result = try await Day3(input: Input.day(3)).solvePart1()
    #expect(result == 331)
  }

  @Test(arguments: [
    """
    #...#
    .....
    .....
    .....
    #...#
    """,
    """
    .#...
    ....#
    .....
    #....
    ...#.
    """,
    """
    ..#..
    .....
    #...#
    .....
    ..#..
    """,
    """
    ....#..
    .......
    #......
    .......
    ......#
    .......
    ..#....
    """,
  ])
  func part2_test_one_square(input: String) async throws {
    let result = try await Day3(input: input).solvePart2()
    #expect(result == 1)
  }

  @Test(
    arguments: [
      """
      #..#..#
      .......
      .......
      #..#..#
      .......
      .......
      #..#..#
      """,
      """
      ..#....
      ....#..
      .#....#
      ...#...
      #....#.
      ..#....
      ....#..
      """,
    ]
  )
  func part2_test_six_squares(input: String) async throws {
    let result = try await Day3(input: input).solvePart2()
    #expect(result == 6)
  }

  @Test func part2_test_five_squares() async throws {
    let input = """
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
      """
    let result = try await Day3(input: input).solvePart2()
    #expect(result == 5)
  }

  @Test func part2_test_196_squares() async throws {
    let input = """
      #######
      #######
      #######
      #######
      #######
      #######
      #######
      """
    let result = try await Day3(input: input).solvePart2()
    #expect(result == 196)
  }

  @Test func part2_solution() async throws {
    let result = try await Day3(input: Input.day(3)).solvePart2()
    #expect(result == 1369)
  }
}
