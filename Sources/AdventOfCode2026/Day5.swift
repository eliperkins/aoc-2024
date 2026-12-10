import AdventOfCodeKit
import Algorithms

public struct Day5: Sendable {
  public static let sample = """
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """

  public let input: String
  public let buttons: [Action]

  public init(
    input: String? = nil
  ) {
    let inputText =
      if let input {
        input
      } else if let input = try? Input.day(5) {
        input
      } else {
        Self.sample
      }
    self.input = inputText
    self.buttons = inputText.split(separator: " ").compactMap { buttonText -> Action? in
      if buttonText == "[oct]" {
        return .octal
      } else if buttonText == "[bksp]" {
        return .backspace
      } else if buttonText.contains("->") {
        let parts = buttonText.dropFirst().dropLast().split(separator: "->")
        if let firstString = parts.first,
          let lastString = parts.last,
          let first = Int(firstString),
          let last = Int(lastString)
        {
          return .replace(first, last)
        }
      } else if buttonText.contains("*"), let value = Int(buttonText.dropFirst(2).dropLast()) {
        return .multiply(value)
      } else if buttonText.contains("/"), let value = Int(buttonText.dropFirst(2).dropLast()) {
        return .divide(value)
      } else if let value = Int(buttonText.dropFirst().dropLast()) {
        return .append(value)
      }
      return nil
    }
  }

  public enum Action: Hashable, Sendable {
    case append(Int)
    case multiply(Int)
    case divide(Int)
    case replace(Int, Int)
    case octal
    case backspace

    public func perform(_ displayValue: Int) -> Int {
      let returnValue =
        switch self {
        case .append(let value):
          displayValue * 10 + value
        case .multiply(let value):
          displayValue * value
        case .divide(let value):
          displayValue / value
        case .replace(let a, let b):
          if let regex = try? Regex("\(a)"),
            let value = Int(String(displayValue).replacing(regex, with: String(b)))
          {
            value
          } else {
            displayValue
          }
        case .octal:
          if let value = Int(String(displayValue, radix: 8)) {
            value
          } else {
            displayValue
          }
        case .backspace:
          displayValue / 10
        }

      if String(returnValue).count > 4 {
        return displayValue
      }

      return returnValue
    }
  }

  public struct MicrowaveDisplay {
    public let buttons: [Action]
    public var displayValue = 0

    public init(buttons: [Action], displayValue: Int = 0) {
      self.buttons = buttons
      self.displayValue = displayValue
    }

    public func actionIsValid(_ action: Action) -> Bool {
      switch action {
      case .append:
        return action.perform(displayValue) != displayValue
      case .multiply, .divide, .octal, .backspace:
        return displayValue > 0 && action.perform(displayValue) != displayValue
      case .replace(let a, _):
        return String(displayValue).contains(String(a))
          && action.perform(displayValue) != displayValue
      }
    }

    public var validButtons: [Action] {
      buttons.filter(actionIsValid)
    }

    public mutating func press(_ action: Action) {
      if !actionIsValid(action) {
        return
      }

      displayValue = action.perform(displayValue)
    }
  }

  public func solvePart1() async throws -> Int {
    var values = Set<Int>()
    for i in 0..<buttons.count {
      for j in 0..<buttons.count {
        for k in 0..<buttons.count {
          var display = MicrowaveDisplay(buttons: buttons)
          display.press(buttons[i])
          display.press(buttons[j])
          display.press(buttons[k])
          values.insert(display.displayValue)
        }
      }
    }

    return values.reduce(0, +)
  }

  public func solvePart2() async throws -> Int {
    var values = Set<Int>()
    var toSearch = [0]
    while let displayValue = toSearch.popLast() {
      for button in buttons {
        var display = MicrowaveDisplay(buttons: buttons, displayValue: displayValue)
        display.press(button)
        let (inserted, _) = values.insert(display.displayValue)
        if inserted {
          toSearch.append(display.displayValue)
        }
      }
    }

    return values.reduce(0, +)
  }
}

extension Day5.Action: CustomDebugStringConvertible {
  public var debugDescription: String {
    switch self {
    case .append(let value):
      return "[+\(value)]"
    case .multiply(let value):
      return "[*\(value)]"
    case .divide(let value):
      return "[/\(value)]"
    case .replace(let a, let b):
      return "[\(a)->\(b)]"
    case .octal:
      return "[oct]"
    case .backspace:
      return "[bksp]"
    }
  }
}
