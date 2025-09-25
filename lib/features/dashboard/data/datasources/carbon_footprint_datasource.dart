import 'dart:convert';

import '../../../../shared/core_imports.dart';

@lazySingleton
class CarbonFootprintDataSource {
  final Dio dio;
  final String apiKey;

  CarbonFootprintDataSource({
    required this.dio,
    @Named('RapidApiKey') required this.apiKey,
  });

  Future<EsgRiskRatingModel> fetchEsgData(String symbol) async {
    final response = await dio.get(
      'https://esg-risk-ratings-for-stocks.p.rapidapi.com/api/v1/resources/esg',
      queryParameters: {'ticker': symbol},
      options: Options(
        headers: {
          'X-RapidAPI-Key': apiKey,
          'X-RapidAPI-Host': 'esg-risk-ratings-for-stocks.p.rapidapi.com',
        },
      ),
    );

    if (response.statusCode == 200) {
      if (response.data is String) {
        final Map<String, dynamic> jsonMap = json.decode(response.data);
        return EsgRiskRatingModel.fromJson(jsonMap);
      } else if (response.data is Map<String, dynamic>) {
        return EsgRiskRatingModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected response format');
      }
    } else {
      throw Exception('Failed to fetch ESG data');
    }
  }
}
