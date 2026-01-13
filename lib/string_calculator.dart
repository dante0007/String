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

    int sum = 0;
    final negatives = <int>[];

    for (final part in payload.split(delimiterPattern)) {
      final token = part.trim();
      if (token.isEmpty) continue;

      final value = int.parse(token);

      if (value < 0) {
        negatives.add(value);
      } else if (value <= 1000) {
        sum += value;
      }
    }

    if (negatives.isNotEmpty) {
      throw Exception('negative numbers not allowed ${negatives.join(',')}');
    }

    return sum;
  }
}
