import 'package:e_commerce_app/common/custom%20shapes/circular_container.dart';
import 'package:e_commerce_app/common/custom%20shapes/rounded_edgets_container.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WPrimaryHeaderContainer extends StatelessWidget {
  const WPrimaryHeaderContainer({
    super.key,
    required this.child,
    required this.height,
  });

  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    return RoundedEdgetsContainer(
      child: Container(
        height: height,
        color: WColors.primary,
        child: Stack(
          children: [
            // circular containers
            Positioned(
              top: -160,
              right: -160,
              child: WCircularContainer(
                height: WSizes.primaryHeaderHeight,
                width: WSizes.primaryHeaderHeight,
                backgroundcolor: WColors.light.withValues(alpha: 0.1),
              ),
            ),

            // circular containers
            Positioned(
              top: 70,
              right: -230,
              child: WCircularContainer(
                height: WSizes.primaryHeaderHeight,
                width: WSizes.primaryHeaderHeight,
                backgroundcolor: WColors.light.withValues(alpha: 0.1),
              ),
            ),

            // child
            child,
          ],
        ),
      ),
    );
  }
}
