part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

class LoadDashboardData extends DashboardEvent {
  final List<String> stockSymbols;
  const LoadDashboardData(this.stockSymbols);

  @override
  List<Object> get props => [stockSymbols];
}
