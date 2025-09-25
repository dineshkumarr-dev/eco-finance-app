import 'package:eco_finance_app/shared/core_imports.dart';

@immutable
class StockEntity {
  final String symbol;
  final double price;
  final String changePercent;
  final double esgScore;
  final double co2Emission;
  final String? sustainabilityRating;

  const StockEntity({
    required this.symbol,
    required this.price,
    required this.changePercent,
    required this.esgScore,
    required this.co2Emission,
    this.sustainabilityRating,
  });
}
