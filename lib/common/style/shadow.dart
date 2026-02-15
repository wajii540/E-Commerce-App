import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class WShadow {
  WShadow._();

  static List<BoxShadow> searchBarShadow(bool dark) {
    return [
      BoxShadow(
        color:
            dark
                ? WColors.white.withValues(alpha: 0.1)
                : WColors.black.withValues(alpha: 0.1),
        spreadRadius: 2.0,
        blurRadius: 4.0,
      ),
    ];
  }

  static List<BoxShadow> verticalProductShadow() {
    return [
      BoxShadow(
        color: WColors.darkGrey.withValues(alpha: 0.1),
        spreadRadius: 7,
        blurRadius: 50,
        offset: Offset(0, 2),
      ),
    ];
  }
}
