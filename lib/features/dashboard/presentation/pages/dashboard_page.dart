import 'package:flutter/material.dart';
import '../../../../shared/core_imports.dart';

@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(LoadPortfolioSymbols());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          padding: DashboardPaddings.dashboardContainer,
          color: AppColors.darkBackground,
          child: BlocBuilder<DashboardBloc, DashboardState>(
            builder: (context, state) {
              if (state is DashboardLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is DashboardLoaded) {
                final greenPercent = (state.greenScore / 100).clamp(0.0, 1.0);
                final stocks = state.stocks;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProfileSection(name: DashboardStrings.userName),
                    SizedBox(height: 10.h),
                    PortfolioDetails(
                      value:
                          '\$${state.totalPortfolioValue.toStringAsFixed(2)}',
                      totalCO2Impact:
                          '${state.totalCO2Impact.toStringAsFixed(2)} ${DashboardStrings.tonsYear}',
                      greenPercent: greenPercent,
                      greenScore: state.greenScore.toStringAsFixed(1),
                    ),
                    SizedBox(height: 15.h),
                    Expanded(child: MyPortfolio(stocks: stocks)),
                  ],
                );
              } else if (state is DashboardError) {
                return Center(
                  child: Text('${DashboardStrings.error} ${state.message}'),
                );
              }
              return SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
