import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';

class WGridLayout extends StatelessWidget {
  const WGridLayout({
    super.key,
    required this.itemCount,
    this.mainAxisExtent = 295,
    required this.itemBuilder,
  });

  final int itemCount;
  final double? mainAxisExtent;
  final Widget Function(BuildContext context, int index) itemBuilder;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: itemCount,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: WSizes.gridViewSpacing,
        mainAxisSpacing: WSizes.gridViewSpacing,
        mainAxisExtent: mainAxisExtent,
      ),
      itemBuilder: itemBuilder,
    );
  }
}
