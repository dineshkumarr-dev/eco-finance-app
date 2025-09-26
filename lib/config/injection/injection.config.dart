// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:eco_finance_app/config/injection/app_module.dart' as _i1051;
import 'package:eco_finance_app/features/dashboard/data/datasources/alpha_vantage_datasource.dart'
    as _i461;
import 'package:eco_finance_app/features/dashboard/data/datasources/carbon_footprint_datasource.dart'
    as _i1006;
import 'package:eco_finance_app/features/dashboard/data/local/local_storage_impl.dart'
    as _i26;
import 'package:eco_finance_app/features/dashboard/data/repositories/carbon_footprint_repository_impl.dart'
    as _i766;
import 'package:eco_finance_app/features/dashboard/data/repositories/stock_price_repository_impl.dart'
    as _i793;
import 'package:eco_finance_app/features/dashboard/data/repositories/stock_search_repository_impl.dart'
    as _i29;
import 'package:eco_finance_app/features/dashboard/domain/usecases/add_stock_to_portfolio_usecase.dart'
    as _i294;
import 'package:eco_finance_app/features/dashboard/domain/usecases/get_carbon_footprint.dart'
    as _i485;
import 'package:eco_finance_app/features/dashboard/domain/usecases/get_portfolio_symbols.dart'
    as _i644;
import 'package:eco_finance_app/features/dashboard/domain/usecases/get_stock_price.dart'
    as _i484;
import 'package:eco_finance_app/features/dashboard/domain/usecases/search_stocks.dart'
    as _i855;
import 'package:eco_finance_app/features/dashboard/presentation/bloc/dashboard_bloc.dart'
    as _i1;
import 'package:eco_finance_app/shared/core_imports.dart' as _i742;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.lazySingleton<_i742.AppRouter>(() => appModule.appRouter());
    gh.lazySingleton<_i742.Dio>(() => appModule.dio());
    gh.factory<String>(
      () => appModule.apiKey,
      instanceName: 'AlphaVantageApiKey',
    );
    gh.lazySingleton<_i742.LocalStorage>(() => _i26.LocalStorageImpl());
    gh.factory<String>(
      () => appModule.esgDataApiKey,
      instanceName: 'EsgDataApiKey',
    );
    gh.lazySingleton<_i461.AlphaVantageDataSource>(
      () => _i461.AlphaVantageDataSource(
        gh<_i742.Dio>(),
        gh<String>(instanceName: 'AlphaVantageApiKey'),
      ),
    );
    gh.lazySingleton<_i742.StockPriceRepository>(
      () => _i793.StockPriceRepositoryImpl(
        gh<_i742.AlphaVantageDataSource>(),
        gh<_i742.LocalStorage>(),
      ),
    );
    gh.lazySingleton<_i742.StockSearchRepository>(
      () => _i29.StockSearchRepositoryImpl(gh<_i742.AlphaVantageDataSource>()),
    );
    gh.lazySingleton<_i855.SearchStocks>(
      () => _i855.SearchStocks(gh<_i742.StockSearchRepository>()),
    );
    gh.lazySingleton<_i1006.CarbonFootprintDataSource>(
      () => _i1006.CarbonFootprintDataSource(
        dio: gh<_i742.Dio>(),
        apiKey: gh<String>(instanceName: 'EsgDataApiKey'),
      ),
    );
    gh.lazySingleton<_i644.GetPortfolioSymbols>(
      () => _i644.GetPortfolioSymbols(gh<_i742.StockPriceRepository>()),
    );
    gh.lazySingleton<_i484.GetStockPrice>(
      () => _i484.GetStockPrice(gh<_i742.StockPriceRepository>()),
    );
    gh.lazySingleton<_i294.AddStocksToPortfolioUsecase>(
      () => _i294.AddStocksToPortfolioUsecase(gh<_i742.StockPriceRepository>()),
    );
    gh.lazySingleton<_i742.CarbonFootprintRepository>(
      () => _i766.CarbonFootprintRepositoryImpl(
        gh<_i742.CarbonFootprintDataSource>(),
      ),
    );
    gh.lazySingleton<_i485.GetCarbonFootprint>(
      () => _i485.GetCarbonFootprint(gh<_i742.CarbonFootprintRepository>()),
    );
    gh.factory<_i1.DashboardBloc>(
      () => _i1.DashboardBloc(
        getStockPrice: gh<_i742.GetStockPrice>(),
        getCarbonFootprint: gh<_i742.GetCarbonFootprint>(),
        searchStocksUseCase: gh<_i742.SearchStocks>(),
        addStocksUseCase: gh<_i742.AddStocksToPortfolioUsecase>(),
        getPortfolioSymbols: gh<_i742.GetPortfolioSymbols>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i1051.AppModule {}
