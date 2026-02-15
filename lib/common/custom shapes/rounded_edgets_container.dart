import 'package:e_commerce_app/common/custom%20shapes/clipper/customeround_clipper.dart';
import 'package:flutter/material.dart';

class RoundedEdgetsContainer extends StatelessWidget {
  const RoundedEdgetsContainer({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: WCustoneRoundEdget(), child: child);
  }
}
