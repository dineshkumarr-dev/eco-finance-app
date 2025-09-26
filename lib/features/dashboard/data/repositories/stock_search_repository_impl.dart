import '../../../../shared/core_imports.dart';

@LazySingleton(as: StockSearchRepository)
class StockSearchRepositoryImpl implements StockSearchRepository {
  final AlphaVantageDataSource remoteDataSource;

  StockSearchRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<StockSearchResultEntity>> searchStocks(String keywords) async {
    final models = await remoteDataSource.searchSymbols(keywords);
    return models.map((model) => model.toEntity()).toList();
  }
}
