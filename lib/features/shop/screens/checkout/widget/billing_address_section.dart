import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WBillingAddressSection extends StatelessWidget {
  const WBillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Address section heading
        WSectionHeading(
          title: "Billing Address",
          buttontitle: "Change",
          onpressed: () {},
        ),
        Text("Unknow Pro", style: Theme.of(context).textTheme.titleLarge),
        SizedBox(height: WSizes.spaceBtwItems / 2),

        Row(
          children: [
            Icon(Icons.phone, size: WSizes.iconSm, color: WColors.darkGrey),
            SizedBox(width: WSizes.spaceBtwItems),
            Text("+92 312456798"),
          ],
        ),
        SizedBox(height: WSizes.spaceBtwItems / 2),
        Row(
          children: [
            Icon(
              Icons.location_history,
              size: WSizes.iconSm,
              color: WColors.darkGrey,
            ),
            SizedBox(width: WSizes.spaceBtwItems),
            Expanded(
              child: Text(
                "House No 295, Hyderabad, Sindh, Pakistan",
                softWrap: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
