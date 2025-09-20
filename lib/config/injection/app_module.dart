import '../../shared/core_imports.dart';

@module
abstract class AppModule {
  @lazySingleton
  AppRouter appRouter() => AppRouter();

  @lazySingleton
  Dio dio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ' https://api.example.com',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        contentType: 'application/json',
      ),
    );

    return dio;
  }
}
