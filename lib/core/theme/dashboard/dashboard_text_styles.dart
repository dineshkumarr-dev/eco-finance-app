import '../../../shared/core_imports.dart';

@immutable
abstract class DashboardTextStyles {
  const DashboardTextStyles._();

  static TextStyle profileAvatar({required Color color}) =>
      TextStyle(color: color, fontSize: 16.sp, fontWeight: FontWeight.w500);

  static TextStyle userName({required Color color}) =>
      TextStyle(color: color, fontSize: 12.sp, fontWeight: FontWeight.w400);

  static TextStyle percentIndicator({required Color color}) =>
      TextStyle(color: color, fontSize: 9.sp, fontWeight: FontWeight.w500);

  static TextStyle summaryTitle({required Color color}) =>
      TextStyle(color: color, fontSize: 11.sp, fontWeight: FontWeight.w500);

  static TextStyle summaryValue({required Color color}) =>
      TextStyle(color: color, fontSize: 11.sp, fontWeight: FontWeight.w400);

  static TextStyle totalPortfolio({required Color color}) =>
      TextStyle(color: color, fontSize: 14.sp, fontWeight: FontWeight.w300);

  static TextStyle portfolioValue({required Color color}) =>
      TextStyle(color: color, fontSize: 30.sp, fontWeight: FontWeight.w500);

  static TextStyle myPortfolio({required Color color}) =>
      TextStyle(color: color, fontSize: 18.sp, fontWeight: FontWeight.w500);

  static TextStyle addStock({required Color color}) =>
      TextStyle(color: color, fontSize: 12.sp, fontWeight: FontWeight.w400);

  static TextStyle noStock({required Color color}) =>
      TextStyle(color: color, fontSize: 16.sp);

  static TextStyle changePercent({required Color color}) =>
      TextStyle(color: color);

  static TextStyle stockSearch({required Color color}) =>
      TextStyle(color: color, fontSize: 18.sp);

  static TextStyle stockSymbol({required Color color}) =>
      TextStyle(color: color, fontSize: 14.sp, fontWeight: FontWeight.w500);

  static TextStyle stockName({required Color color}) =>
      TextStyle(fontSize: 13.sp, color: color);

  static final TextStyle selectedButton = TextStyle(fontSize: 16.sp);

  static TextStyle stockPrice({required Color color}) =>
      TextStyle(color: color, fontSize: 14.sp, fontWeight: FontWeight.w400);

  static TextStyle stockEsgScore({required Color color}) =>
      TextStyle(color: color, fontSize: 12.sp, fontWeight: FontWeight.w500);

  static TextStyle stockSus({required Color color}) =>
      TextStyle(color: color, fontSize: 12.sp, fontWeight: FontWeight.w500);
}
