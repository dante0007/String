class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    RegExp delimiterPattern = RegExp(r'[,\n]');
    String payload = numbers;

    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      final customDelimiter = numbers.substring(2, newlineIndex);
      payload = numbers.substring(newlineIndex + 1);

      delimiterPattern = RegExp('${RegExp.escape(customDelimiter)}|\n');
    }

    final values = payload.split(delimiterPattern).map(int.parse).toList();
    final negativeNumbers = values.where((n) => n < 0).toList();

    if (negativeNumbers.isNotEmpty) {
      final firstNegative = negativeNumbers.first;
      throw Exception('negative numbers not allowed $firstNegative');
    }

    return values.fold(0, (sum, n) => sum + n);
  }
}