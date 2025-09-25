import '../../shared/core_imports.dart';

@module
abstract class AppModule {
  @lazySingleton
  AppRouter appRouter() => AppRouter();

  @lazySingleton
  Dio dio() {
    final dio = Dio(
      BaseOptions(
        // baseUrl: 'https://www.alphavantage.co/',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        contentType: 'application/json',
      ),
    );

    return dio;
  }

  @Named('AlphaVantageApiKey')
  String get apiKey => 'NM8YT9J4C4NBHMNY';

  @Named('RapidApiKey')
  String get rapidApiKey =>
      'e8105c48c4msh1ad0e058e0a2aaap174d10jsn14c2f742d540';
}
