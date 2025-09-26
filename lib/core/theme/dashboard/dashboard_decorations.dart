import 'package:flutter/material.dart';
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

  static InputDecoration searchBar({
    required Color borderColor,
    required Color enableBorderColor,
    required Color focusedBorderColor,
  }) => InputDecoration(
    labelText: DashboardStrings.searchBySymbol,
    prefixIcon: Icon(Icons.search),
    border: OutlineInputBorder(
      borderRadius: DashboardBorderRadius.searchBar,
      borderSide: BorderSide(width: 0.8.w, color: borderColor),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: DashboardBorderRadius.searchBar,
      borderSide: BorderSide(width: 0.8.w, color: enableBorderColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: DashboardBorderRadius.searchBar,
      borderSide: BorderSide(width: 1.w, color: focusedBorderColor),
    ),
  );
}
