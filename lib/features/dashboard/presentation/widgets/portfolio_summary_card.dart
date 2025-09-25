import 'package:flutter/material.dart';
import '../../../../shared/core_imports.dart';

class PortfolioSummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData? icon;
  final Color backgroundColor;
  final double? progressPercent;
  final double? fixedHeight;

  const PortfolioSummaryCard({
    required this.title,
    required this.value,
    this.icon,
    required this.backgroundColor,
    this.progressPercent,
    this.fixedHeight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: fixedHeight,
      padding: DashboardPaddings.summaryCard,
      decoration: DashboardDecorations.summaryCard(color: backgroundColor),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null)
            Icon(icon, size: 35.sp, color: AppColors.ecoGreenLight),
          if (icon != null) SizedBox(width: 8.w),
          if (progressPercent != null)
            CircularPercentIndicator(
              radius: 15.r,
              lineWidth: 2.2.w,
              percent: progressPercent!.clamp(0.0, 1.0),
              center: Text(
                '${(progressPercent! * 100).toInt()}%',
                style: DashboardTextStyles.percentIndicator(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
              progressColor: AppColors.ecoGreenLight,
              backgroundColor: Theme.of(context).colorScheme.onPrimary,
            ),
          if (progressPercent != null) SizedBox(width: 8.w),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: DashboardTextStyles.summaryTitle(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
              Text(
                value,
                style: DashboardTextStyles.summaryValue(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
