import 'package:test/test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  late StringCalculator calculator;

  setUp(() {
    calculator = StringCalculator();
  });

  test('empty string returns 0', () {
    expect(calculator.add(''), 0);
  });

  test('single number returns itself', () {
    expect(calculator.add('1'), 1);
  });
  
  test('two comma-separated numbers return sum', () {
    expect(calculator.add('1,2'), 3);
  });

  test('multiple numbers return sum', () {
    expect(calculator.add('1,2,3,4,5'), 15);
  });

  test('newlines work as delimiters', () {
    expect(calculator.add('1\n2,3'), 6);
  });

  test('custom delimiter is supported', () {
    expect(calculator.add('//;\n1;2'), 3);
  });

  test('negative number throws exception with number in message', () {
    expect(
      () => calculator.add('-1,2'),
      throwsA(predicate((e) =>
          e is Exception &&
          e.toString().contains('negative numbers not allowed -1'))),
    );
  });

  test('multiple negatives are listed in exception message', () {
    expect(
      () => calculator.add('-1,2,-3'),
      throwsA(predicate((e) =>
          e is Exception &&
          e.toString().contains('negative numbers not allowed -1,-3'))),
    );
  });

  test('ignores numbers greater than 1000', () {
    expect(calculator.add('2,1001'), 2);
  });

  test('ignores empty parts between delimiters', () {
    expect(calculator.add('1,,3'), 4);
  });


}
