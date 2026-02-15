import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/common/widgets/brands/brands_card.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class WBrandShowcase extends StatelessWidget {
  const WBrandShowcase({super.key, required this.images});

  final List<String> images;
  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return WRoundedContainer(
      showBorder: true,
      borderColor: WColors.darkGrey,
      backgroundColor: Colors.transparent,
      padding: EdgeInsets.all(WSizes.md),
      margin: EdgeInsets.only(bottom: WSizes.spaceBtwItems),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WBrandCard(showborder: false),

          Row(
            children:
                images.map((image) => buildBrandImage(dark, image)).toList(),
          ),
        ],
      ),
    );
  }

  Widget buildBrandImage(bool dark, String image) {
    return Expanded(
      child: WRoundedContainer(
        height: 100,
        margin: EdgeInsets.only(right: WSizes.sm),
        padding: EdgeInsets.all(WSizes.md),
        backgroundColor: dark ? WColors.darkGrey : WColors.light,
        child: Image(image: AssetImage(image), fit: BoxFit.contain),
      ),
    );
  }
}
