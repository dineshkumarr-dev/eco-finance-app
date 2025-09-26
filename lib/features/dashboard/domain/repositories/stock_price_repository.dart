import '../../../../shared/core_imports.dart';

abstract class StockPriceRepository {
  Future<StockEntity> getStockPrice(String symbol);
  Future<void> addStockToPortfolio(List<String> symbols);
  Future<List<String>> getPortfolioSymbols();
}
