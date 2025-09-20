import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

Size getDesignSize(BuildContext context) {
  final width = MediaQuery.of(context).size.width;

  if (kIsWeb) {
    if (width >= 1440) {
      return const Size(1440, 900);
    } else if (width >= 768) {
      return const Size(768, 1024);
    } else {
      return const Size(375, 812);
    }
  } else {
    if (width >= 600) {
      return const Size(768, 1024);
    } else {
      return const Size(375, 812);
    }
  }
}
