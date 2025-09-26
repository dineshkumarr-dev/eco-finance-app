import '../../../../shared/core_imports.dart';

@lazySingleton
class GetPortfolioSymbols {
  final StockPriceRepository repository;

  GetPortfolioSymbols(this.repository);

  Future<List<String>> call() async {
    return repository.getPortfolioSymbols();
  }
}
