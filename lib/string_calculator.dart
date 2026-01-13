class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final delimiterPattern = RegExp(r'[,\n]');
    final parts = numbers.split(delimiterPattern);

    return parts.map(int.parse).fold(0, (sum, n) => sum + n);
  }
}