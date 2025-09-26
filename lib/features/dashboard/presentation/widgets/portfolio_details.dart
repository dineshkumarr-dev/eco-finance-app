import 'package:flutter/material.dart';
import '../../../../shared/core_imports.dart';

class PortfolioDetails extends StatefulWidget {
  final String value;
  final String totalCO2Impact;
  final double greenPercent;
  final String greenScore;
  const PortfolioDetails({
    super.key,
    required this.value,
    required this.totalCO2Impact,
    required this.greenPercent,
    required this.greenScore,
  });

  @override
  State<PortfolioDetails> createState() => _PortfolioDetailsState();
}

class _PortfolioDetailsState extends State<PortfolioDetails> {
  final GlobalKey _co2CardKey = GlobalKey();
  final GlobalKey _greenScoreCardKey = GlobalKey();

  double maxHeight = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _calculateMaxHeight());
  }

  void _calculateMaxHeight() {
    final RenderBox? co2Box =
        _co2CardKey.currentContext?.findRenderObject() as RenderBox?;
    final RenderBox? greenBox =
        _greenScoreCardKey.currentContext?.findRenderObject() as RenderBox?;

    if (co2Box != null && greenBox != null) {
      setState(() {
        maxHeight = co2Box.size.height > greenBox.size.height
            ? co2Box.size.height
            : greenBox.size.height;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          DashboardStrings.totalPortfolio,
          style: DashboardTextStyles.totalPortfolio(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        Text(
          widget.value,
          style: DashboardTextStyles.portfolioValue(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        SizedBox(height: 10.h),
        Row(
          children: [
            // Expanded(
            //   child: PortfolioSummaryCard(
            //     title: DashboardStrings.co2Impact,
            //     value: widget.totalCO2Impact,
            //     icon: Icons.eco,
            //     backgroundColor: AppColors.ecoGreenDark,
            //     fixedHeight: maxHeight > 0 ? maxHeight : null,
            //   ),
            // ),
            // SizedBox(width: 8.w),
            Expanded(
              child: PortfolioSummaryCard(
                title: DashboardStrings.greenScore,
                value: widget.greenScore,
                backgroundColor: AppColors.cardBackground,
                progressPercent: widget.greenPercent,
                fixedHeight: maxHeight > 0 ? maxHeight : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
