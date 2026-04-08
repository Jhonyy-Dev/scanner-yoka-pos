class AppCurrency {
  final String code;
  final String symbol;
  final String name;
  final String country;

  const AppCurrency({
    required this.code,
    required this.symbol,
    required this.name,
    required this.country,
  });

  static const List<AppCurrency> latinAmericanCurrencies = [
    AppCurrency(code: 'ARS', symbol: '\$', name: 'Peso Argentino', country: 'Argentina'),
    AppCurrency(code: 'BOB', symbol: 'Bs', name: 'Boliviano', country: 'Bolivia'),
    AppCurrency(code: 'BRL', symbol: 'R\$', name: 'Real Brasileño', country: 'Brasil'),
    AppCurrency(code: 'CLP', symbol: '\$', name: 'Peso Chileno', country: 'Chile'),
    AppCurrency(code: 'COP', symbol: '\$', name: 'Peso Colombiano', country: 'Colombia'),
    AppCurrency(code: 'CRC', symbol: '₡', name: 'Colón', country: 'Costa Rica'),
    AppCurrency(code: 'CUP', symbol: '\$', name: 'Peso Cubano', country: 'Cuba'),
    AppCurrency(code: 'DOP', symbol: 'RD\$', name: 'Peso Dominicano', country: 'Rep. Dominicana'),
    AppCurrency(code: 'USD', symbol: '\$', name: 'Dólar', country: 'Ecuador / El Salvador / Panamá'),
    AppCurrency(code: 'GTQ', symbol: 'Q', name: 'Quetzal', country: 'Guatemala'),
    AppCurrency(code: 'HTG', symbol: 'G', name: 'Gourde', country: 'Haití'),
    AppCurrency(code: 'HNL', symbol: 'L', name: 'Lempira', country: 'Honduras'),
    AppCurrency(code: 'MXN', symbol: '\$', name: 'Peso Mexicano', country: 'México'),
    AppCurrency(code: 'NIO', symbol: 'C\$', name: 'Córdoba', country: 'Nicaragua'),
    AppCurrency(code: 'PAB', symbol: 'B/.', name: 'Balboa', country: 'Panamá'),
    AppCurrency(code: 'PYG', symbol: '₲', name: 'Guaraní', country: 'Paraguay'),
    AppCurrency(code: 'PEN', symbol: 'S/', name: 'Sol Peruano', country: 'Perú'),
    AppCurrency(code: 'UYU', symbol: '\$U', name: 'Peso Uruguayo', country: 'Uruguay'),
    AppCurrency(code: 'VES', symbol: 'Bs.S', name: 'Bolívar Soberano', country: 'Venezuela'),
  ];

  static AppCurrency get defaultCurrency =>
      latinAmericanCurrencies.firstWhere((c) => c.code == 'USD');

  static AppCurrency fromCode(String code) {
    return latinAmericanCurrencies.firstWhere(
      (c) => c.code == code,
      orElse: () => defaultCurrency,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppCurrency && runtimeType == other.runtimeType && code == other.code;

  @override
  int get hashCode => code.hashCode;
}
