import '../../../../shared/core_imports.dart';

abstract class StockSearchRepository {
  Future<List<StockSearchResultEntity>> searchStocks(String keywords);
}