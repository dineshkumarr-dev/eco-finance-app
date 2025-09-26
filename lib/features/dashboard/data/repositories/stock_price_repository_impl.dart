import '../../../../shared/core_imports.dart';

@LazySingleton(as: StockPriceRepository)
class StockPriceRepositoryImpl implements StockPriceRepository {
  final AlphaVantageDataSource remoteDataSource;
  final LocalStorage localStorage;

  StockPriceRepositoryImpl(this.remoteDataSource, this.localStorage);

  @override
  Future<StockEntity> getStockPrice(String symbol) async {
    final model = await remoteDataSource.fetchPrice(symbol);
    return model.toEntity();
  }

  @override
  Future<void> addStockToPortfolio(List<String> symbols) async {
    await localStorage.addStockSymbols(symbols);
  }

  @override
  Future<List<String>> getPortfolioSymbols() async {
    return localStorage.getStockSymbols();
  }
}
