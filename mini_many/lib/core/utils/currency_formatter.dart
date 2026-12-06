String formatKwd(double amount, String languageCode) {
  final value = amount == amount.roundToDouble()
      ? amount.toStringAsFixed(0)
      : amount.toStringAsFixed(3);
  return languageCode == 'ar' ? '$value د.ك' : 'KWD $value';
}
