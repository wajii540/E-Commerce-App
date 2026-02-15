import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/common/widgets/images/circular_image.dart';
import 'package:e_commerce_app/common/widgets/text/brand_title_with_verify_icons.dart';
import 'package:e_commerce_app/common/widgets/text/product_price_text.dart';
import 'package:e_commerce_app/common/widgets/text/product_title%20_text.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WProductMetaData extends StatelessWidget {
  const WProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // sale tag, price, discount price
        Row(
          children: [
            // sale tag
            WRoundedContainer(
              radius: WSizes.sm,
              backgroundColor: WColors.warning.withValues(alpha: 0.8),
              padding: EdgeInsets.symmetric(
                horizontal: WSizes.sm,
                vertical: WSizes.xs,
              ),
              child: Text("20%", style: Theme.of(context).textTheme.labelLarge),
            ),
            SizedBox(width: WSizes.spaceBtwItems),
            // product price
            Text(
              "\$250",
              style: Theme.of(context).textTheme.titleSmall!.apply(
                decoration: TextDecoration.lineThrough,
              ),
            ),
            SizedBox(width: WSizes.spaceBtwItems),
            // discount price
            WproductPriceText(price: "160", isLarge: true),
            Spacer(),

            IconButton(onPressed: () {}, icon: Icon(Icons.share)),
          ],
        ),
        SizedBox(height: WSizes.spaceBtwItems / 1.5),

        WProductTitleText(title: "Apple iphone 11"),
        SizedBox(height: WSizes.spaceBtwItems / 1.5),
        // roduct status
        Row(
          children: [
            WProductTitleText(title: "Status"),
            SizedBox(width: WSizes.spaceBtwItems),
            Text("In Stock", style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        SizedBox(height: WSizes.spaceBtwItems / 1.5),

        Row(
          children: [
            WCircularImage(
              image: UImages.appleLogo,
              width: 32,
              height: 32,
              padding: 0,
            ),
            SizedBox(width: WSizes.spaceBtwItems),
            WBrandTitleWithVerifyIcons(title: "Apple"),
          ],
        ),
      ],
    );
  }
}
