import '../../shared/core_imports.dart';

@module
abstract class AppModule {
  @lazySingleton
  AppRouter appRouter() => AppRouter();

  @lazySingleton
  Dio dio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        contentType: 'application/json',
      ),
    );

    return dio;
  }

  @Named('AlphaVantageApiKey')
  String get apiKey => '33e6e7aed1mshc7b1bd113bf77b5p123383jsn2f701694310a';

  @Named('EsgDataApiKey')
  String get esgDataApiKey =>
      '33e6e7aed1mshc7b1bd113bf77b5p123383jsn2f701694310a';
}
