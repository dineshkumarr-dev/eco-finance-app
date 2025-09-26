import '../../../../shared/core_imports.dart';

@LazySingleton(as: CarbonFootprintRepository)
class CarbonFootprintRepositoryImpl implements CarbonFootprintRepository {
  final CarbonFootprintDataSource remoteDataSource;

  CarbonFootprintRepositoryImpl(this.remoteDataSource);

  @override
  Future<StockEntity?> getCarbonFootprint(String symbol) async {
    final esgRating = await remoteDataSource.fetchEsgData(symbol);

    return StockEntity(
      symbol: symbol,
      price: 0,
      changePercent: '',
      esgScore: esgRating.totalEsg,
      co2Emission: 0,
      sustainabilityRating: esgRating.esgPerformance,
    );
  }
}
