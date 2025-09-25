import '../../../shared/core_imports.dart';

@immutable
abstract class DashboardDecorations {
  const DashboardDecorations._();

  static BoxDecoration profileAvatar({required Color color}) =>
      BoxDecoration(color: color, shape: BoxShape.circle);

  static BoxDecoration summaryCard({required Color color}) => BoxDecoration(
    color: color,
    borderRadius: DashboardBorderRadius.summaryCard,
  );
}
