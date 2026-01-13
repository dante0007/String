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

    final parts = payload.split(delimiterPattern);
    return parts.map(int.parse).fold(0, (sum, n) => sum + n);
  }
}