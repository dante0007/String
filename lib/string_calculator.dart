class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final tokens = numbers.split(',');
    final values = tokens.map(int.parse);

    return values.fold(0, (sum, value) => sum + value);
  }
}
