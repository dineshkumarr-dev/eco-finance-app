import '../../../../shared/core_imports.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

@injectable
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetStockPrice getStockPrice;
  final GetCarbonFootprint getCarbonFootprint; // commented out

  DashboardBloc({required this.getStockPrice, required this.getCarbonFootprint})
    : super(DashboardInitial()) {
    on<LoadDashboardData>((event, emit) async {
      emit(DashboardLoading());

      try {
        List<StockEntity> stocksData = [];
        double totalValue = 0;
        double totalCO2 = 0;

        for (String symbol in event.stockSymbols) {
          final stockPrice = await getStockPrice(symbol);
          final carbonData = await getCarbonFootprint(symbol);

          final combinedStockData = StockEntity(
            symbol: symbol,
            price: stockPrice.price,
            changePercent: stockPrice.changePercent,
            esgScore: carbonData.esgScore,
            co2Emission: carbonData.co2Emission,
            sustainabilityRating: carbonData.sustainabilityRating,
          );

          stocksData.add(combinedStockData);
          totalValue += stockPrice.price;
          totalCO2 += carbonData.co2Emission;
        }

        double greenScore = 0;
        if (stocksData.isNotEmpty) {
          greenScore =
              stocksData.map((s) => s.esgScore).reduce((a, b) => a + b) /
              stocksData.length;
        }

        emit(
          DashboardLoaded(
            totalPortfolioValue: totalValue,
            totalCO2Impact: 0,
            greenScore: greenScore,
            stocks: stocksData,
          ),
        );
      } catch (e) {
        emit(DashboardError(e.toString()));
      }
    });
  }
}
