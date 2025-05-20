enum Currency {
  ars(symbol: '\$', currencyCode: 'ARS', countryCode: 'AR'),
  eur(symbol: '€', currencyCode: 'EURO', countryCode: 'EU'),
  syp(symbol: '£', currencyCode: 'SYP', countryCode: 'SY'),
  usd(symbol: '\$', currencyCode: 'USD', countryCode: 'US'),
  cad(symbol: '\$', currencyCode: 'CAD', countryCode: 'CA'),
  cop(symbol: '\$', currencyCode: 'COP', countryCode: 'CO');

  final String symbol;
  final String currencyCode;
  final String countryCode;

  const Currency({
    required this.symbol,
    required this.currencyCode,
    required this.countryCode,
  });

  String get key => name;

  String get display => '$symbol / $currencyCode';

  static Currency fromKey(String key) {
    try {
      return Currency.values.firstWhere((e) => e.name == key);
    } catch (_) {
      return Currency.usd;
    }
  }
}
