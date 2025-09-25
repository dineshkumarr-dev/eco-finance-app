import '../../shared/core_imports.dart';

extension ScreenScalerX on BuildContext {
  ScreenScaler get scaler => ScreenScaler.instance;
}

extension SizeScale on num {
  double get sp => ScreenScaler.instance.scale(this);
  double get w => ScreenScaler.instance.scaleWidth(this);
  double get h => ScreenScaler.instance.scaleHeight(this);
  double get r => ScreenScaler.instance.scaleWidth(this);
}
