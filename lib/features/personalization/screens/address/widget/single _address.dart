import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WSingleAddress extends StatelessWidget {
  const WSingleAddress({super.key, required this.isSeleted});

  final bool isSeleted;

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return WRoundedContainer(
      showBorder: true,
      backgroundColor:
          isSeleted
              ? WColors.primary.withValues(alpha: 0.5)
              : Colors.transparent,
      borderColor:
          isSeleted
              ? Colors.transparent
              : dark
              ? WColors.darkGrey
              : WColors.grey,
      width: double.infinity,
      padding: EdgeInsets.all(WSizes.md),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // name
              Text(
                "Unknow Pro",
                style: Theme.of(context).textTheme.titleLarge,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: WSizes.spaceBtwItems / 2),

              //phone number
              Text(
                "+92 312345678",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: WSizes.spaceBtwItems / 2),

              // address
              Text("+House No.295, Hyderabad, Sindh, Pakistan"),
              SizedBox(height: WSizes.spaceBtwItems / 2),
            ],
          ),

          if (isSeleted)
            Positioned(
              top: 0,
              bottom: 0,
              right: 6,
              child: Icon(Iconsax.tick_circle5),
            ),
        ],
      ),
    );
  }
}
