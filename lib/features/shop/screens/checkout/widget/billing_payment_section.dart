import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class WBillingPaymentSection extends StatelessWidget {
  const WBillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Column(
      children: [
        // [text] section heading
        WSectionHeading(
          title: "Payement Method",
          showActionButton: true,
          buttontitle: "Change",
          onpressed: () {},
        ),
        SizedBox(height: WSizes.spaceBtwItems / 2),

        Row(
          children: [
            // payment logo
            WRoundedContainer(
              width: 60,
              height: 35,
              backgroundColor: dark ? WColors.light : WColors.dark,
              padding: EdgeInsets.all(WSizes.sm),
              child: Image(
                image: AssetImage(UImages.masterCard),
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(width: WSizes.spaceBtwItems / 2),

            // // payment name
            Text("Google Pay", style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ],
    );
  }
}
