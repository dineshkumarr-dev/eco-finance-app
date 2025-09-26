import '../../../../shared/core_imports.dart';

abstract class CarbonFootprintRepository {
  Future<StockEntity?> getCarbonFootprint(String symbol);
}
