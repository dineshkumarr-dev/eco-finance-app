import '../../../../shared/core_imports.dart';

@lazySingleton
class GetStockPrice {
  final StockPriceRepository repository;

  GetStockPrice(this.repository);

  Future<StockEntity> call(String symbol) async {
    return await repository.getStockPrice(symbol);
  }
}
