import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/common/widgets/icons/circuler_icon.dart';
import 'package:e_commerce_app/common/widgets/images/rounded_images.dart';
import 'package:e_commerce_app/common/widgets/text/brand_title_with_verify_icons.dart';
import 'package:e_commerce_app/common/widgets/text/product_price_text.dart';
import 'package:e_commerce_app/common/widgets/text/product_title%20_text.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WProductCartHorizantal extends StatelessWidget {
  const WProductCartHorizantal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Container(
      width: 310,
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(WSizes.productImageRadius),
        color: dark ? WColors.darkGrey : WColors.white,
      ),
      child: Row(
        children: [
          WRoundedContainer(
            height: 120,
            padding: EdgeInsets.all(WSizes.sm),
            backgroundColor: dark ? WColors.dark : WColors.light,
            child: Stack(
              children: [
                // image thumbnail
                SizedBox(
                  height: 120,
                  width: 120,
                  child: WRoundedImages(imageURl: UImages.productImage15),
                ),

                //Favourite icon
                // discount tag
                Positioned(
                  top: 11.0,
                  child: WRoundedContainer(
                    radius: WSizes.sm,
                    backgroundColor: WColors.warning.withValues(alpha: 0.8),
                    padding: EdgeInsets.symmetric(
                      horizontal: WSizes.sm,
                      vertical: WSizes.xs,
                    ),
                    child: Text(
                      "20%",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                ),

                // favourite icon
                Positioned(
                  right: 0,
                  top: 0,
                  child: WCircularIcon(
                    icon: Iconsax.heart5,
                    color: WColors.error,
                  ),
                ),
              ],
            ),
          ),

          // right postion
          SizedBox(
            width: 172,
            child: Padding(
              padding: const EdgeInsets.only(left: WSizes.sm, top: WSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // upper part
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // product title
                      WProductTitleText(
                        title: "Blue Bata Shoes",
                        smallSize: true,
                      ),
                      SizedBox(height: WSizes.spaceBtwItems),

                      // product brand
                      WBrandTitleWithVerifyIcons(title: "Bata"),
                    ],
                  ),
                  Spacer(),
                  // lower part
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(child: WproductPriceText(price: "75")),

                      Container(
                        width: WSizes.iconLg * 1.2,
                        height: WSizes.iconLg * 1.2,
                        decoration: BoxDecoration(
                          color: WColors.primary,
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(WSizes.cardRadiusMd),
                            topLeft: Radius.circular(WSizes.cardRadiusMd),
                          ),
                        ),
                        child: Icon(Iconsax.add, color: WColors.light),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
