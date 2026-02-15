import 'package:e_commerce_app/common/style/shadow.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/constants/texts.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WSearchBar extends StatelessWidget {
  const WSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = WHelperFunction.isDarkMode(context);
    return Positioned(
      bottom: 0,
      right: WSizes.spaceBtwSections,
      left: WSizes.spaceBtwSections,
      child: Container(
        height: WSizes.searchBarheight,
        padding: EdgeInsets.symmetric(horizontal: WSizes.md),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(WSizes.borderRadiusLg),
          color: dark ? WColors.dark : WColors.light,
          boxShadow: WShadow.searchBarShadow(dark),
        ),
        child: Row(
          children: [
            Icon(
              Iconsax.search_normal,
              color: dark ? WColors.light : WColors.darkGrey,
            ),
            SizedBox(width: WSizes.spaceBtwItems),
            Text(
              UTexts.searchBarTitle,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
