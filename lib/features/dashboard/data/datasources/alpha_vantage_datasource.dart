import '../../../../shared/core_imports.dart';

@lazySingleton
class AlphaVantageDataSource {
  final Dio dio;
  final String apiKey;

  AlphaVantageDataSource(this.dio, @Named('AlphaVantageApiKey') this.apiKey);

  Future<StockPriceModel> fetchPrice(String symbol) async {
    final response = await dio.get(
      'https://www.alphavantage.co/query',
      queryParameters: {
        'function': 'GLOBAL_QUOTE',
        'symbol': symbol,
        'apikey': apiKey,
      },
    );

    if (response.statusCode == 200) {
      return StockPriceModel.fromJson(response.data);
    } else {
      throw Exception('Failed to fetch stock price');
    }
  }
}
