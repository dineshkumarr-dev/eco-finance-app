import '../../../../shared/core_imports.dart';

@LazySingleton(as: StockPriceRepository)
class StockPriceRepositoryImpl implements StockPriceRepository {
  final AlphaVantageDataSource remoteDataSource;

  StockPriceRepositoryImpl(this.remoteDataSource);

  @override
  Future<StockEntity> getStockPrice(String symbol) async {
    final model = await remoteDataSource.fetchPrice(symbol);
    return model.toEntity();
  }
}
