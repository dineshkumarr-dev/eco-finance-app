import '../../../../shared/core_imports.dart';

abstract class StockPriceRepository {
  Future<StockEntity> getStockPrice(String symbol);
}
