import 'package:flutter/material.dart';
import '../../../../shared/core_imports.dart';

class MyPortfolio extends StatelessWidget {
  final List<StockEntity> stocks;

  const MyPortfolio({super.key, required this.stocks});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              DashboardStrings.myPortfolio,
              style: DashboardTextStyles.myPortfolio(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            Spacer(),
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.cardBackground,
                padding: DashboardPaddings.addStockButton,
              ),
              onPressed: () {
                context.router.push(StockSearchRoute());
              },
              child: Text(
                DashboardStrings.addStock,
                style: DashboardTextStyles.addStock(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
            SizedBox(width: 4.w),
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.cardBackground,
                padding: DashboardPaddings.addStockButton,
              ),
              onPressed: () {
                context.read<DashboardBloc>().add(LoadPortfolioSymbols());
              },
              child: Text(
                DashboardStrings.refresh,
                style: DashboardTextStyles.addStock(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Expanded(
          child: stocks.isEmpty
              ? Center(
                  child: Text(
                    DashboardStrings.noStock,
                    style: DashboardTextStyles.noStock(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                )
              : ListView.separated(
                  itemCount: stocks.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final stock = stocks[index];

                    return StockListTile(
                      symbol: stock.symbol,
                      price: '\$${stock.price.toStringAsFixed(2)}',
                      changePercent: stock.changePercent,
                      esg: stock.esgScore.toStringAsFixed(1),
                      co2:
                          '${stock.co2Emission.toStringAsFixed(1)} ${DashboardStrings.tons}',
                      sustainabilityRating:
                          stock.sustainabilityRating ?? DashboardStrings.na,
                    );
                  },
                ),
        ),
      ],
    );
  }
}
