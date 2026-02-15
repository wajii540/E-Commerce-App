import 'package:e_commerce_app/common/widgets/images/rounded_images.dart';
import 'package:e_commerce_app/common/widgets/text/brand_title_with_verify_icons.dart';
import 'package:e_commerce_app/common/widgets/text/product_title%20_text.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class WCartitem extends StatelessWidget {
  const WCartitem({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Row(
      children: [
        // product image...
        WRoundedImages(
          imageURl: UImages.productImage4a,
          height: 60,
          width: 60,
          padding: EdgeInsets.all(WSizes.sm),
          backgroundcolor: dark ? WColors.darkGrey : WColors.light,
        ),
        SizedBox(width: WSizes.spaceBtwItems),

        // brands, name , variation
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WBrandTitleWithVerifyIcons(title: "iPhone"),
              WProductTitleText(title: "IPhone 11 64 GB W", maxLines: 1),

              // varaition or attributes
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Color ",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: "Green ",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    TextSpan(
                      text: "Storage ",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: "512GB ",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
