import '../../../shared/core_imports.dart';

@immutable
abstract class DashboardPaddings {
  const DashboardPaddings._();

  static final EdgeInsets dashboardContainer = EdgeInsets.all(12.w);
  static final EdgeInsets profileAvatar = EdgeInsets.all(10.sp);
  static final EdgeInsets summaryCard = EdgeInsets.symmetric(
    horizontal: 10.w,
    vertical: 10.h,
  );
  static final EdgeInsets addStockButton = EdgeInsets.all(12.w);
  static final EdgeInsets stockCard = EdgeInsets.all(8.w);
}
