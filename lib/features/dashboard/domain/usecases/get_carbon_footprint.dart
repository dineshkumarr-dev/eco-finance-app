import '../../../../shared/core_imports.dart';

@lazySingleton
class GetCarbonFootprint {
  final CarbonFootprintRepository repository;

  GetCarbonFootprint(this.repository);

  Future<StockEntity?> call(String symbol) async {
    return await repository.getCarbonFootprint(symbol);
  }
}
