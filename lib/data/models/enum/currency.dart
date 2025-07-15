enum Currency {
  eur(symbol: '€', currencyCode: 'EURO'),
  gbp(symbol: '£', currencyCode: 'GBP'),
  usd(symbol: '\$', currencyCode: 'USD'),
  cad(symbol: '\$', currencyCode: 'CAD'),
  rub(symbol: '₽', currencyCode: 'RUB');

  final String symbol;
  final String currencyCode;

  const Currency({required this.symbol, required this.currencyCode});

  String get key => name;

  String get display => '$symbol / $currencyCode';

  static Currency fromKey(String key) {
    try {
      return Currency.values.firstWhere((e) => e.currencyCode == key);
    } catch (_) {
      return Currency.usd;
    }
  }
}
