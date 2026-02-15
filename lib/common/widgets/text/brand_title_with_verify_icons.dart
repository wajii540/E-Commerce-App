import 'package:e_commerce_app/common/widgets/text/brand_titl_text.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/sizes.dart';

class WBrandTitleWithVerifyIcons extends StatelessWidget {
  const WBrandTitleWithVerifyIcons({
    super.key,
    required this.title,
    this.maxLines = 1,
    this.textColor,
    this.iconColor = WColors.primary,
    this.textAlign = TextAlign.center,
    this.brandTextSize = TextSizes.small,
  });

  final String title;
  final int maxLines;
  final Color? textColor, iconColor;
  final TextAlign? textAlign;
  final TextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        /// Brand Title
        Flexible(
          child: WBrandTitleText(
            title: title,
            maxLines: maxLines,
            textAlign: textAlign,
            brandTextSize: brandTextSize,
            color: textColor,
          ),
        ),
        SizedBox(width: WSizes.xs),

        /// Verify Icon
        Icon(Iconsax.verify5, color: WColors.primary, size: WSizes.iconXs),
      ],
    );
  }
}
