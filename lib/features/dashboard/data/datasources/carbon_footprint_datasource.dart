import 'dart:convert';

import '../../../../shared/core_imports.dart';

@lazySingleton
class CarbonFootprintDataSource {
  final Dio dio;
  final String apiKey;

  CarbonFootprintDataSource({
    required this.dio,
    @Named('EsgDataApiKey') required this.apiKey,
  });

  Future<EsgRiskRatingModel> fetchEsgData(
    String symbol, {
    int retries = 3,
  }) async {
    int attempt = 0;

    while (attempt < retries) {
      attempt++;

      try {
        final response = await dio.get(
          'https://esg-risk-ratings-for-stocks.p.rapidapi.com/api/v1/resources/esg',
          queryParameters: {'ticker': symbol},
          options: Options(
            headers: {
              'X-RapidAPI-Key': apiKey,
              'X-RapidAPI-Host': 'esg-risk-ratings-for-stocks.p.rapidapi.com',
            },
            validateStatus: (status) => status != null && status < 600,
          ),
        );

        if (response.statusCode == 200) {
          if (response.data is String) {
            final Map<String, dynamic> jsonMap = json.decode(response.data);
            final model = EsgRiskRatingModel.fromJson(jsonMap);
            return model;
          } else if (response.data is Map<String, dynamic>) {
            final model = EsgRiskRatingModel.fromJson(response.data);
            return model;
          } else {
            throw Exception('Unexpected response format');
          }
        } else {
          throw Exception(
            'Failed to fetch ESG data with status ${response.statusCode}',
          );
        }
      } on DioException catch (e) {
        if (attempt >= retries) {
          throw Exception(
            'Failed to fetch ESG data for $symbol after $retries attempts: $e',
          );
        }

        await Future.delayed(Duration(seconds: 2 * attempt));
      } catch (e) {
        throw Exception('Unexpected error for $symbol: $e');
      }
    }

    throw Exception(
      'Failed to fetch ESG data for $symbol after $retries attempts.',
    );
  }
}
