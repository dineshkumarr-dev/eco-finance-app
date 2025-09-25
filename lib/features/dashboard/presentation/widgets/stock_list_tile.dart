import 'package:eco_finance_app/shared/core_imports.dart';
import 'package:flutter/material.dart';

class StockListTile extends StatelessWidget {
  final String symbol;
  final String price;
  final String changePercent;
  final String esg;
  final String co2;
  final String sustainabilityRating;

  const StockListTile({
    super.key,
    required this.symbol,
    required this.price,
    required this.changePercent,
    required this.esg,
    required this.co2,
    required this.sustainabilityRating,
  });

  @override
  Widget build(BuildContext context) {
    final bool isNegativeChange = changePercent.startsWith('-');
    return Card(
      child: Padding(
        padding: DashboardPaddings.stockCard,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(symbol),
                Column(
                  children: [
                    Text(price),
                    Row(
                      children: [
                        Icon(
                          isNegativeChange
                              ? Icons.arrow_downward
                              : Icons.arrow_upward,
                          color: isNegativeChange
                              ? Theme.of(context).colorScheme.error
                              : Theme.of(context).colorScheme.secondary,
                          size: 16.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          changePercent,
                          style: DashboardTextStyles.changePercent(
                            color: isNegativeChange
                                ? Theme.of(context).colorScheme.error
                                : Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${DashboardStrings.egsScore} $esg'),
                Text(
                  '${DashboardStrings.sustainability} $sustainabilityRating',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
