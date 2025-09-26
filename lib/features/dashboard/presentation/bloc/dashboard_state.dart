part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final double totalPortfolioValue;
  final double totalCO2Impact;
  final double greenScore;
  final List<StockEntity> stocks;

  const DashboardLoaded({
    required this.totalPortfolioValue,
    required this.totalCO2Impact,
    required this.greenScore,
    required this.stocks,
  });

  @override
  List<Object> get props => [
    totalPortfolioValue,
    totalCO2Impact,
    greenScore,
    stocks,
  ];
}

class DashboardSearchResults extends DashboardState {
  final List<StockSearchResultEntity> searchResults;

  const DashboardSearchResults(this.searchResults);

  @override
  List<Object> get props => [searchResults];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object> get props => [message];
}
