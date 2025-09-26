import '../../../shared/core_imports.dart';

@immutable
abstract class DashboardBorderRadius {
  const DashboardBorderRadius._();

  static final BorderRadius summaryCard = BorderRadius.circular(8.r);
  static final BorderRadius searchBar = BorderRadius.circular(8.r);
  static final BorderRadius stockCard = BorderRadius.circular(8.r);
  static final BorderRadius selectedButton = BorderRadius.circular(32.r);
}
