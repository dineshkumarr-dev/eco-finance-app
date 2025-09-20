import '../../shared/core_imports.dart';

class ScreenScaler {
  ScreenScaler._();
  static final ScreenScaler instance = ScreenScaler._();

  late Size _designSize;
  late Size _deviceSize;

  double _scaleW = 1.0;
  double _scaleH = 1.0;
  double _scaleText = 1.0;

  bool _initialized = false;

  void init({
    required Size designSize,
    required Size deviceSize,
    bool scaleTextByMin = true,
  }) {
    assert(
      designSize.width > 0 && designSize.height > 0,
      'designSize must be > 0',
    );
    assert(
      deviceSize.width > 0 && deviceSize.height > 0,
      'deviceSize must be > 0',
    );

    _designSize = designSize;
    _deviceSize = deviceSize;

    _scaleW = _deviceSize.width / _designSize.width;
    _scaleH = _deviceSize.height / _designSize.height;

    _scaleText = scaleTextByMin ? min(_scaleW, _scaleH) : _scaleW;

    _initialized = true;
  }

  double get scaleW => _scaleW;
  double get scaleH => _scaleH;
  double get scaleText => _scaleText;
  Size get designSize => _designSize;
  Size get deviceSize => _deviceSize;

  double scale(num value) {
    _ensureInit();
    return value * _scaleText;
  }

  double scaleWidth(num value) {
    _ensureInit();
    return value * _scaleW;
  }

  double scaleHeight(num value) {
    _ensureInit();
    return value * _scaleH;
  }

  void _ensureInit() {
    assert(
      _initialized,
      'ScreenScaler.init must be called before using scale helpers.',
    );
  }
}
