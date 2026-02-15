import 'package:flutter/material.dart';

class WCircularContainer extends StatelessWidget {
  const WCircularContainer({
    super.key,
    this.height = 400,
    this.width = 400,
    this.radius = 400,
    this.padding,
    this.margin,
    this.child,
    this.backgroundcolor,
  });

  final double height, width, radius;
  final EdgeInsetsGeometry? padding, margin;
  final Widget? child;
  final Color? backgroundcolor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundcolor,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}
