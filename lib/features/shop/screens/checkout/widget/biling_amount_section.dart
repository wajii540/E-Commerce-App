import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WBillinAmountSection extends StatelessWidget {
  const WBillinAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text("Subtotal", style: Theme.of(context).textTheme.bodyMedium),
            Spacer(),
            Text("\$343", style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: WSizes.spaceBtwItems / 2),

        Row(
          children: [
            Expanded(
              child: Text(
                "Shipping",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Text("\$343", style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: WSizes.spaceBtwItems / 2),

        Row(
          children: [
            Expanded(
              child: Text(
                "Tax Fee",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Text("\$343", style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: WSizes.spaceBtwItems / 2),

        Row(
          children: [
            Expanded(
              child: Text(
                "Order Total",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Text("\$3324", style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ],
    );
  }
}
