import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WOrderList extends StatelessWidget {
  const WOrderList({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return ListView.separated(
      separatorBuilder:
          (context, index) => SizedBox(height: WSizes.spaceBtwItems),
      itemCount: 10,
      itemBuilder: (context, index) {
        return WRoundedContainer(
          showBorder: true,
          backgroundColor: dark ? WColors.dark : WColors.white,
          padding: EdgeInsets.all(WSizes.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // first row
              Row(
                children: [
                  // ship icon
                  Icon(Iconsax.ship),
                  SizedBox(width: WSizes.spaceBtwItems),
                  // texts
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Processing",
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.apply(color: WColors.primary),
                      ),
                      Text(
                        "01 Jan 2025",
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                  Spacer(),

                  IconButton(
                    onPressed: () {},
                    icon: Icon(Iconsax.arrow_right_34, size: WSizes.iconMd),
                  ),
                ],
              ),
              SizedBox(height: WSizes.spaceBtwItems),

              // second row
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        // icon
                        Icon(Iconsax.tag),
                        SizedBox(width: WSizes.spaceBtwItems),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // order
                            Text(
                              "Order",
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            // value
                            Text(
                              "GYS324",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                        Spacer(),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Row(
                      children: [
                        Icon(Iconsax.calendar),
                        SizedBox(width: WSizes.spaceBtwItems),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // shapping date
                            Text(
                              "Shapping Date",
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            // date
                            Text(
                              "06 Jan 2026",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                        Spacer(),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
