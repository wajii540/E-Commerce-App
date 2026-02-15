import 'package:e_commerce_app/features/shop/screens/cart%20screen/cart_screen.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class WCartCountericon extends StatelessWidget {
  const WCartCountericon({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = WHelperFunction.isDarkMode(context);
    return Stack(
      children: [
        IconButton(
          onPressed: () => Get.to(() => CartScreen()),
          icon: Icon(Iconsax.shopping_bag),
          color: WColors.light,
        ),
        Positioned(
          right: 6,
          child: Container(
            height: 18,
            width: 18,
            decoration: BoxDecoration(
              color: dark ? WColors.dark : WColors.light,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                "2",
                style: Theme.of(context).textTheme.labelLarge!.apply(
                  fontSizeFactor: 0.8,
                  color: dark ? WColors.light : WColors.dark,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
