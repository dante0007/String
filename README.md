# String Calculator TDD Kata

![Dart](https://img.shields.io/badge/Dart-100%25-blue)
![Tests](https://img.shields.io/badge/tests-passing-brightgreen)
![TDD](https://img.shields.io/badge/methodology-TDD-orange)

Pure Dart implementation of the Incubyte String Calculator Kata developed incrementally using TDD (RED → GREEN → REFACTOR).

## Requirements

1. Empty string returns 0
2. Single number returns itself
3. Two comma-separated numbers return sum
4. Any amount of comma-separated numbers return sum
5. Newlines work as delimiters (along with commas)
6. Custom delimiter support (`//[delimiter]\n[numbers...]`)
7. Negative numbers throw an exception with the negative number(s) listed
8. Multiple negative numbers are shown, separated by commas

## Features Implemented

| # | Feature | Example | Output | Status |
|---|---------|---------|--------|--------|
| 1 | Empty string returns 0 | `add("")` | `0` | ✅ |
| 2 | Single number returns itself | `add("1")` | `1` | ✅ |
| 3 | Two numbers sum | `add("1,2")` | `3` | ✅ |
| 4 | Multiple numbers sum | `add("1,2,3,4,5")` | `15` | ✅ |
| 5 | Newline delimiter supported | `add("1\n2,3")` | `6` | ✅ |
| 6 | Custom delimiter supported | `add("//;\n1;2")` | `3` | ✅ |
| 7 | Negative numbers throw | `add("-1,2")` | `Exception` | ✅ |
| 8 | Multiple negatives listed | `add("-1,2,-3")` | `Exception` | ✅ |

> Exception message format: `negative numbers not allowed -1,-3`

## Bonus

- Ignore numbers > 1000
- Ignore empty tokens (e.g. `1,,3`)

## Usage Examples

```dart
import 'package:string_calculator/string_calculator.dart';

void main() {
  final calc = StringCalculator();

  print(calc.add(''));           // 0
  print(calc.add('1'));          // 1
  print(calc.add('1,2,3'));      // 6
  print(calc.add('1\n2,3'));     // 6
  print(calc.add('//;\n1;2'));   // 3

  try {
    calc.add('-1,2,-3');
  } catch (e) {
    print(e); // Exception: negative numbers not allowed -1,-3
  }
}
## Running instructions (how to test)
- Install dependencies: dart pub get
- Run tests: dart test

## Test Coverage (Optional)
 Generate coverage:
  - dart test --coverage=coverage
  - dart run coverage:format_coverage \
    --lcov \
    --in=coverage \
    --out=coverage/lcov.info \
    --packages=.dart_tool/package_config.json \
    --report-on=lib
  - genhtml coverage/lcov.info -o coverage/html
  - open coverage/html/index.html



## Test Results

![All Tests Passing](screenshots/tests_passing.png)

## TDD Process

![Commit History](screenshots/commit_history.png)

## Test Coverage 

![Test Coverage](screenshots/test_coverage.png)


## Author information
Akash Kumar Prasad
Git: https://github.com/dante0007
January 2026 — Incubyte TDD Assessment
