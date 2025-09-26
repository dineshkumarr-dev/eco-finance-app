part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

class LoadPortfolioSymbols extends DashboardEvent {}

class LoadDashboardData extends DashboardEvent {
  final List<String> stockSymbols;
  const LoadDashboardData(this.stockSymbols);

  @override
  List<Object> get props => [stockSymbols];
}

class SearchStocksData extends DashboardEvent {
  final String query;
  const SearchStocksData(this.query);

  @override
  List<Object> get props => [query];
}

class AddStocksToPortfolio extends DashboardEvent {
  final List<String> symbols;
  const AddStocksToPortfolio(this.symbols);
  @override
  List<Object> get props => [symbols];
}
