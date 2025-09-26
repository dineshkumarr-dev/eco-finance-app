import '../../../../shared/core_imports.dart';

@lazySingleton
class AlphaVantageDataSource {
  final Dio dio;
  final String apiKey;

  AlphaVantageDataSource(this.dio, @Named('AlphaVantageApiKey') this.apiKey);

  Future<StockPriceModel> fetchPrice(String symbol, {int retries = 3}) async {
    int attempt = 0;

    while (attempt < retries) {
      attempt++;

      try {
        final response = await dio.get(
          'https://alpha-vantage.p.rapidapi.com/query',
          queryParameters: {
            'function': 'GLOBAL_QUOTE',
            'symbol': symbol,
            'datatype': 'json',
          },
          options: Options(
            headers: {
              'x-rapidapi-host': 'alpha-vantage.p.rapidapi.com',
              'x-rapidapi-key': apiKey,
            },
          ),
        );

        if (response.data != null &&
            response.data is Map &&
            response.data['Global Quote'] != null) {
          return StockPriceModel.fromJson(response.data);
        } else {
          throw Exception('Invalid data for $symbol');
        }
      } on DioException catch (e) {
        if (attempt >= retries) {
          throw Exception(
            'Failed to fetch $symbol after $retries attempts: $e',
          );
        }

        await Future.delayed(Duration(seconds: 2 * attempt));
      } catch (e) {
        throw Exception('Unexpected error for $symbol: $e');
      }
    }

    throw Exception('Failed to fetch $symbol after $retries attempts.');
  }

  Future<List<StockSearchResultModel>> searchSymbols(String keywords) async {
    final response = await dio.get(
      'https://alpha-vantage.p.rapidapi.com/query',
      queryParameters: {
        'function': 'SYMBOL_SEARCH',
        'keywords': keywords,
        'datatype': 'json',
      },
      options: Options(
        headers: {
          'x-rapidapi-host': 'alpha-vantage.p.rapidapi.com',
          'x-rapidapi-key': apiKey,
        },
      ),
    );

    if (response.statusCode == 200) {
      final bestMatches = response.data['bestMatches'] as List<dynamic>?;

      if (bestMatches == null) return [];

      return bestMatches
          .map((json) => StockSearchResultModel.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to search symbols');
    }
  }
}