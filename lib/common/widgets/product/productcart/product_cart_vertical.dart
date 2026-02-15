import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/common/style/shadow.dart';
import 'package:e_commerce_app/common/widgets/icons/circuler_icon.dart';
import 'package:e_commerce_app/common/widgets/images/rounded_images.dart';
import 'package:e_commerce_app/common/widgets/text/brand_title_with_verify_icons.dart';
import 'package:e_commerce_app/common/widgets/text/product_price_text.dart';
import 'package:e_commerce_app/common/widgets/text/product_title%20_text.dart';
import 'package:e_commerce_app/features/shop/screens/detail%20product/detail_product_screen.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class WProductCartVertical extends StatelessWidget {
  const WProductCartVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return GestureDetector(
      onTap: () => Get.to(() => DetailProductScreen()),
      child: Container(
        width: 180,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: WShadow.verticalProductShadow(),
          borderRadius: BorderRadius.circular(WSizes.productImageRadius),
          color: dark ? WColors.darkGrey : WColors.white,
        ),
        child: Column(
          children: [
            // thumnail, favourite button and diccount tag
            WRoundedContainer(
              width: 180,
              padding: EdgeInsets.all(WSizes.sm),
              backgroundColor: dark ? WColors.dark : WColors.light,
              child: Stack(
                children: [
                  // thumnail
                  Center(
                    child: WRoundedImages(imageURl: UImages.productImage5),
                  ),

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
            SizedBox(height: WSizes.spaceBtwItems / 2),

            //Detail
            Padding(
              padding: const EdgeInsets.only(left: WSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // product title
                  WProductTitleText(
                    title: "Floral Affairs Bodywash",
                    smallSize: true,
                  ),
                  SizedBox(height: WSizes.spaceBtwItems / 2),
                  // brand name and verify icon
                  WBrandTitleWithVerifyIcons(title: "bata"),
                ],
              ),
            ),
            Spacer(),

            // product price add button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // product price
                Padding(
                  padding: const EdgeInsets.only(left: WSizes.sm),
                  child: WproductPriceText(price: "70"),
                ),

                // add button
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
    );
  }
}
