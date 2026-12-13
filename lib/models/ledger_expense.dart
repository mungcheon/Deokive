class LedgerExpense {
  final String id;
  final String title;
  final DateTime date;
  final int amountMinor;
  final String currencyCode;

  const LedgerExpense({
    required this.id,
    required this.title,
    required this.date,
    required this.amountMinor,
    required this.currencyCode,
  });

  static int currencyScale(String code) =>
      const {'USD', 'EUR', 'CNY'}.contains(code) ? 100 : 1;

  static int? parseAmount(String input, String code) {
    final value = input.trim();
    if (!RegExp(r'^(?:\d+|\d{1,3}(?:,\d{3})+)(?:\.\d{1,2})?$')
        .hasMatch(value)) {
      return null;
    }
    final scale = currencyScale(code);
    final parts = value.replaceAll(',', '').split('.');
    final whole = int.tryParse(parts.first);
    if (whole == null ||
        whole > 999999999999 ||
        (scale == 1 && parts.length > 1)) {
      return null;
    }
    final fraction =
        parts.length == 1 ? 0 : int.parse(parts[1].padRight(2, '0'));
    final amount = whole * scale + fraction;
    return amount > 0 ? amount : null;
  }

  String get inputAmount {
    final scale = currencyScale(currencyCode);
    if (scale == 1) return amountMinor.toString();
    return '${amountMinor ~/ scale}.${(amountMinor % scale).toString().padLeft(2, '0')}';
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'date': date.toIso8601String(),
        'amountMinor': amountMinor,
        'currency': currencyCode,
      };

  static List<LedgerExpense> readList(Object? value) {
    if (value is! List) return [];
    final entries = <String, LedgerExpense>{};
    for (final entry in value) {
      if (entry is! Map) continue;
      final id = entry['id'];
      final title = entry['title'];
      final dateValue = entry['date'];
      final amount = entry['amountMinor'];
      final currency = entry['currency'];
      final date = dateValue is String ? DateTime.tryParse(dateValue) : null;
      if (id is! String ||
          id.isEmpty ||
          title is! String ||
          title.trim().isEmpty ||
          date == null ||
          amount is! int ||
          amount <= 0 ||
          amount > 99999999999999 ||
          currency is! String ||
          !const {'KRW', 'JPY', 'USD', 'EUR', 'CNY'}.contains(currency)) {
        continue;
      }
      entries[id] = LedgerExpense(
        id: id,
        title: title.trim(),
        date: DateTime(date.year, date.month, date.day),
        amountMinor: amount,
        currencyCode: currency,
      );
    }
    return entries.values.toList();
  }
}
