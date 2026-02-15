import 'package:e_commerce_app/common/widgets/icons/circuler_icon.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WCartAddAndRemoveButton extends StatelessWidget {
  const WCartAddAndRemoveButton({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Row(
      children: [
        // decrement
        WCircularIcon(
          icon: Iconsax.minus,
          width: 32,
          height: 32,
          size: WSizes.iconSm,
          color: dark ? WColors.light : WColors.black,
          backgroundColor: dark ? WColors.darkGrey : WColors.light,
        ),
        SizedBox(width: WSizes.spaceBtwItems),

        // text for counting
        Text("2", style: Theme.of(context).textTheme.titleSmall),
        SizedBox(width: WSizes.spaceBtwItems),

        // increment
        WCircularIcon(
          icon: Iconsax.add,
          width: 32,
          height: 32,
          size: WSizes.iconSm,
          color: dark ? WColors.dark : WColors.light,
          backgroundColor: WColors.primary,
        ),
      ],
    );
  }
}
