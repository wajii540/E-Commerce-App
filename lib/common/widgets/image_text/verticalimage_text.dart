import 'package:e_commerce_app/common/custom%20shapes/circular_container.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class WVerticalyImageText extends StatelessWidget {
  const WVerticalyImageText({
    super.key,
    required this.image,
    required this.title,
    required this.textcolor,
    this.backgroundcolor,
    required this.onTap,
  });

  final String image, title;
  final Color textcolor;
  final Color? backgroundcolor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    bool dark = WHelperFunction.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          // circular image
          WCircularContainer(
            height: 56,
            width: 56,
            backgroundcolor:
                backgroundcolor ?? (dark ? WColors.dark : WColors.light),
            padding: EdgeInsets.all(WSizes.sm),
            child: Image(image: AssetImage(image), fit: BoxFit.cover),
          ),
          SizedBox(height: WSizes.spaceBtwItems / 2),

          // title
          SizedBox(
            width: 55,
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.labelMedium!.apply(color: textcolor),
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
