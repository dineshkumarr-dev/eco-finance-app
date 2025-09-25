import 'package:flutter/material.dart';
import 'shared/core_imports.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = getIt<AppRouter>();

    return MultiBlocProvider(
      providers: [
        // BlocProvider<DashboardBloc>(create: (_) => getIt<DashboardBloc>()),
        BlocProvider<DashboardBloc>.value(value: getIt<DashboardBloc>()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Eco Finance App',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        routerDelegate: AutoRouterDelegate(appRouter),
        routeInformationParser: appRouter.defaultRouteParser(),
        routeInformationProvider: appRouter.routeInfoProvider(),
        builder: (context, child) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final deviceSize = Size(
                constraints.maxWidth,
                constraints.maxHeight,
              );
              final designSize = getDesignSize(context);

              ScreenScaler.instance.init(
                designSize: designSize,
                deviceSize: deviceSize,
                scaleTextByMin: true,
              );

              return child ?? const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }
}
