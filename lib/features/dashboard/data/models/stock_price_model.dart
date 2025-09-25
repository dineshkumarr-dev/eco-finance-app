import 'package:eco_finance_app/shared/core_imports.dart';

// @immutable
// class StockPriceModel {
//   final String symbol;
//   final double price;

//   const StockPriceModel({required this.symbol, required this.price});

//   factory StockPriceModel.fromJson(Map<String, dynamic> json) {
//     final quote = json['Global Quote'];
//     return StockPriceModel(
//       symbol: quote['01. symbol'] as String,
//       price: double.parse(quote['05. price']),
//     );
//   }

//   StockEntity toEntity() =>
//       StockEntity(symbol: symbol, price: price, esgScore: 0, co2Emission: 0);
// }

@immutable
class StockPriceModel {
  final String symbol;
  final double open;
  final double high;
  final double low;
  final double price;
  final int volume;
  final String latestTradingDay;
  final double previousClose;
  final double change;
  final String changePercent;

  const StockPriceModel({
    required this.symbol,
    required this.open,
    required this.high,
    required this.low,
    required this.price,
    required this.volume,
    required this.latestTradingDay,
    required this.previousClose,
    required this.change,
    required this.changePercent,
  });

  factory StockPriceModel.fromJson(Map<String, dynamic> json) {
    final quote = json['Global Quote'] as Map<String, dynamic>;
    return StockPriceModel(
      symbol: quote['01. symbol'] as String,
      open: double.tryParse(quote['02. open'] ?? '') ?? 0,
      high: double.tryParse(quote['03. high'] ?? '') ?? 0,
      low: double.tryParse(quote['04. low'] ?? '') ?? 0,
      price: double.tryParse(quote['05. price'] ?? '') ?? 0,
      volume: int.tryParse(quote['06. volume'] ?? '') ?? 0,
      latestTradingDay: quote['07. latest trading day'] as String,
      previousClose: double.tryParse(quote['08. previous close'] ?? '') ?? 0,
      change: double.tryParse(quote['09. change'] ?? '') ?? 0,
      changePercent: quote['10. change percent'] as String,
    );
  }

  StockEntity toEntity() => StockEntity(
    symbol: symbol,
    price: price,
    changePercent: changePercent,
    esgScore: 0,
    co2Emission: 0,
  );
}
