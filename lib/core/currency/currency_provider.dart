import 'package:flutter/foundation.dart';
import '../../core/data/hive_database.dart';
import 'app_currency.dart';

class CurrencyProvider extends ChangeNotifier {
  static const String _currencyKey = 'selected_currency_code';

  late AppCurrency _currency;

  AppCurrency get currency => _currency;
  String get symbol => _currency.symbol;
  String get code => _currency.code;

  CurrencyProvider() {
    _loadCurrency();
  }

  void _loadCurrency() {
    final savedCode = HiveDatabase.settingsBox.get(_currencyKey, defaultValue: 'USD');
    _currency = AppCurrency.fromCode(savedCode);
  }

  Future<void> setCurrency(AppCurrency newCurrency) async {
    if (_currency == newCurrency) return;
    _currency = newCurrency;
    await HiveDatabase.settingsBox.put(_currencyKey, newCurrency.code);
    notifyListeners();
  }

  String format(double amount) {
    return '${_currency.symbol}${amount.toStringAsFixed(2)}';
  }
}
