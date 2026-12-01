import ArgumentParser
import Foundation

struct Test: AsyncParsableCommand {
    @OptionGroup var options: Options

    static let configuration: CommandConfiguration = CommandConfiguration(
        abstract: "Tests the solution for the given day."
    )

    func run() async throws {
        let task = Process()
        task.executableURL = URL(string: "/usr/bin/env")!
        task.arguments = [
            "swift", "test", "-c", "release", "--filter", "AdventOfCode\(options.year)Tests.Day\(options.day)Tests",
        ]
        try task.run()
        task.waitUntilExit()

        if task.terminationStatus == 0 {
            print("􁁛  Tests passed!")
        } else {
            print("􀢄  Tests failed!")
        }
    }
}
