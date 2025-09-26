import '../../../../shared/core_imports.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

@injectable
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetStockPrice getStockPrice;
  final GetCarbonFootprint getCarbonFootprint;
  final SearchStocks searchStocksUseCase;
  final AddStocksToPortfolioUsecase addStocksUseCase;
  final GetPortfolioSymbols getPortfolioSymbols;

  DashboardBloc({
    required this.getStockPrice,
    required this.getCarbonFootprint,
    required this.searchStocksUseCase,
    required this.addStocksUseCase,
    required this.getPortfolioSymbols,
  }) : super(DashboardInitial()) {
    on<LoadPortfolioSymbols>((event, emit) async {
      try {
        final symbols = await getPortfolioSymbols();
        add(LoadDashboardData(symbols));
      } catch (e) {
        emit(DashboardError('Failed to load portfolio symbols: $e'));
      }
    });

    on<LoadDashboardData>((event, emit) async {
      emit(DashboardLoading());

      try {
        List<StockEntity> stocksData = [];
        double totalValue = 0;
        double totalCO2 = 0;

        print(event.stockSymbols);

        bool isValidSymbol(String symbol) {
          final pattern = RegExp(r'^[A-Z]{1,5}$');
          return pattern.hasMatch(symbol.trim());
        }

        for (String symbol in event.stockSymbols) {
          if (!isValidSymbol(symbol)) {
            continue;
          }

          try {
            final stockPrice = await getStockPrice(symbol);

            StockEntity? carbonData;
            bool esgAvailable = true;

            try {
              carbonData = await getCarbonFootprint(symbol);
            } catch (e) {
              esgAvailable = false;
              carbonData = null;
            }

            final combinedStockData = StockEntity(
              symbol: symbol,
              price: stockPrice.price,
              changePercent: stockPrice.changePercent,
              esgScore: esgAvailable ? carbonData!.esgScore : 0,
              co2Emission: esgAvailable ? carbonData!.co2Emission : 0,
              sustainabilityRating: esgAvailable
                  ? carbonData!.sustainabilityRating
                  : 'N/A',
            );

            stocksData.add(combinedStockData);
            totalValue += stockPrice.price;
            totalCO2 += esgAvailable ? carbonData!.co2Emission : 0;
          } catch (e) {
            print('Failed to load data for $symbol: $e');
          }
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
            totalCO2Impact: totalCO2,
            greenScore: greenScore,
            stocks: stocksData,
          ),
        );
      } catch (e) {
        emit(DashboardError(e.toString()));
      }
    });

    on<SearchStocksData>((event, emit) async {
      if (event.query.isEmpty) {
        emit(DashboardInitial());
        return;
      }
      emit(DashboardLoading());

      try {
        final results = await searchStocksUseCase(event.query);
        emit(DashboardSearchResults(results));
      } catch (e) {
        emit(DashboardError(e.toString()));
      }
    });

    on<AddStocksToPortfolio>((event, emit) async {
      try {
        await addStocksUseCase(event.symbols);
        final updatedSymbols = await getPortfolioSymbols();
        add(LoadDashboardData(updatedSymbols));
      } catch (e) {
        emit(DashboardError(e.toString()));
      }
    });
  }
}
