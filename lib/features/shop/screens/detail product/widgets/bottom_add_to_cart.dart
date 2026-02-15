import 'package:e_commerce_app/common/widgets/icons/circuler_icon.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WBottomAddToCart extends StatelessWidget {
  const WBottomAddToCart({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: WSizes.defaultSpace,
        vertical: WSizes.defaultSpace / 2,
      ),
      decoration: BoxDecoration(
        color: dark ? WColors.darkGrey : WColors.light,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(WSizes.cardRadiusLg),
          topRight: Radius.circular(WSizes.cardRadiusLg),
        ),
      ),
      child: Row(
        children: [
          // decrement icon
          WCircularIcon(
            icon: Iconsax.minus,
            backgroundColor: WColors.darkGrey,
            width: 40,
            height: 40,
            color: WColors.white,
          ),
          SizedBox(width: WSizes.spaceBtwItems),

          // text
          Text("2", style: Theme.of(context).textTheme.titleSmall),
          SizedBox(width: WSizes.spaceBtwItems),

          // increment icon
          WCircularIcon(
            icon: Iconsax.add,
            backgroundColor: WColors.black,
            width: 40,
            height: 40,
            color: WColors.white,
          ),
          Spacer(),

          // add to cart button
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(WSizes.md),
              backgroundColor: WColors.black,
              side: BorderSide(color: WColors.black),
            ),
            child: Row(
              children: [
                Icon(Iconsax.shopping_bag),
                SizedBox(width: WSizes.spaceBtwItems / 2),
                Text("Add to cart"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
