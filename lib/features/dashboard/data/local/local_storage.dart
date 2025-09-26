abstract class LocalStorage {
  Future<void> addStockSymbols(List<String> symbols);
  Future<void> removeStockSymbol(String symbol);
  Future<List<String>> getStockSymbols();
}
