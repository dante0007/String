# String Calculator TDD Kata (Dart)

Pure Dart implementation of the Incubyte String Calculator Kata using TDD.

## Requirements Implemented
1. add("") => 0
2. add("1") => 1
3. add("1,2") => 3
4. add("1,2,3,4,5") => 15
5. add("1\n2,3") => 6
6. add("//;\n1;2") => 3
7. negatives throw: "negative numbers not allowed -1"
8. multiple negatives: "negative numbers not allowed -1,-3"

## Bonus
- Ignore numbers > 1000
- Ignore empty tokens (e.g. "1,,3")

## Usage
```dart
import 'package:string_calculator/string_calculator.dart';

void main() {
  final calc = StringCalculator();
  print(calc.add('1,2,3')); // 6
}
