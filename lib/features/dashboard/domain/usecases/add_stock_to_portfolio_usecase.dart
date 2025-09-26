import '../../../../shared/core_imports.dart';

@lazySingleton
class AddStocksToPortfolioUsecase {
  final StockPriceRepository repository;
  AddStocksToPortfolioUsecase(this.repository);


  Future<void> call(List<String> symbols) async {
    await repository.addStockToPortfolio(symbols);
  }
}