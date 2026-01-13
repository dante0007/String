class StringCalculator {

  int _parse(String s) => int.parse(s);

  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    if (numbers.contains(',')) {
      final parts = numbers.split(',');
      return _parse(parts[0]) + _parse(parts[1]);
    }

    return _parse(numbers);
  }
}