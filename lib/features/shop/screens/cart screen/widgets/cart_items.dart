import 'package:e_commerce_app/common/widgets/product/cart/cart_add_remove_button.dart';
import 'package:e_commerce_app/common/widgets/product/cart/cart_item.dart';
import 'package:e_commerce_app/common/widgets/text/product_price_text.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WCartitems extends StatelessWidget {
  const WCartitems({super.key, this.showPriceandAddandRemovebuttons = true});

  final bool showPriceandAddandRemovebuttons;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder:
          (context, index) => SizedBox(height: WSizes.spaceBtwSections),
      itemCount: 2,
      itemBuilder: (context, index) {
        return Column(
          children: [
            // cart item
            WCartitem(),
            if (showPriceandAddandRemovebuttons)
              SizedBox(height: WSizes.spaceBtwItems),

            // price counter buttons
            if (showPriceandAddandRemovebuttons)
              Row(
                children: [
                  // extra space
                  SizedBox(width: 70),

                  // Quantity button
                  WCartAddAndRemoveButton(),
                  Spacer(),

                  //  product price text
                  WproductPriceText(price: "323"),
                ],
              ),
          ],
        );
      },
    );
  }
}
