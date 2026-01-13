class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    var delimiterPattern = RegExp(r'[,\n]');
    var numbersSection = numbers;

    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      final delimiter = numbers.substring(2, newlineIndex);

      numbersSection = numbers.substring(newlineIndex + 1);
      delimiterPattern = RegExp('${RegExp.escape(delimiter)}|\n');
    }

    final tokens = numbersSection.split(delimiterPattern);
    return tokens.map(int.parse).fold(0, (sum, n) => sum + n);
  }
}
