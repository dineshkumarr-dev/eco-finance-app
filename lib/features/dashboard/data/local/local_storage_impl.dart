import '../../../../shared/core_imports.dart';

@LazySingleton(as: LocalStorage)
class LocalStorageImpl implements LocalStorage {
  static const _key = 'portfolio_stock_symbols';

  @override
  Future<void> addStockSymbols(List<String> symbols) async {
    final prefs = await SharedPreferences.getInstance();
    final currentSymbols = prefs.getStringList(_key) ?? [];
    final updatedSymbols = {...currentSymbols, ...symbols}.toList();
    await prefs.setStringList(_key, updatedSymbols);
  }

  @override
  Future<void> removeStockSymbol(String symbol) async {
    final prefs = await SharedPreferences.getInstance();
    final symbols = prefs.getStringList(_key) ?? [];
    symbols.remove(symbol);
    await prefs.setStringList(_key, symbols);
  }

  @override
  Future<List<String>> getStockSymbols() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }
}
