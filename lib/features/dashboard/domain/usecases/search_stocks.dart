import '../../../../shared/core_imports.dart';

@lazySingleton
class SearchStocks {
  final StockSearchRepository repository;

  SearchStocks(this.repository);

  Future<List<StockSearchResultEntity>> call(String keywords) async {
    return repository.searchStocks(keywords);
  }
}
