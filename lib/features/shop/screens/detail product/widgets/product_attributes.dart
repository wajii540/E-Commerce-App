import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/common/widgets/chips/choice_chips.dart';
import 'package:e_commerce_app/common/widgets/text/product_price_text.dart';
import 'package:e_commerce_app/common/widgets/text/product_title%20_text.dart';
import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class ProductAttributes extends StatelessWidget {
  const ProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Column(
      children: [
        // selected atrributes pricing and description
        WRoundedContainer(
          padding: EdgeInsets.all(WSizes.md),
          backgroundColor: dark ? WColors.darkGrey : WColors.grey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // title, price & stock
              Row(
                children: [
                  // [text] varaition heading
                  WSectionHeading(title: "Varation", showActionButton: false),
                  SizedBox(width: WSizes.spaceBtwItems),

                  Column(
                    children: [
                      // price, sale price, actial price
                      Row(
                        children: [
                          // [text] price
                          WProductTitleText(title: "Price : ", smallSize: true),

                          // actual price
                          Text(
                            "250",
                            style: Theme.of(context).textTheme.titleSmall!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                          SizedBox(width: WSizes.spaceBtwItems),

                          // sale price
                          WproductPriceText(price: "200"),
                        ],
                      ),

                      // stock sataus
                      Row(
                        children: [
                          WProductTitleText(title: "Stock : ", smallSize: true),
                          Text(
                            "In Stock",
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              // Attributes description
              WProductTitleText(
                title: "This is a product of iphone 11 with 512 GB",
                smallSize: true,
                maxLines: 1,
              ),
            ],
          ),
        ),
        SizedBox(height: WSizes.spaceBtwItems),

        // Atrributes color
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WSectionHeading(title: "Colors", showActionButton: false),
            SizedBox(height: WSizes.spaceBtwItems / 2),
            Wrap(
              spacing: WSizes.sm,
              children: [
                WCoiceChip(text: "Red", selected: true, onselected: (value) {}),
                WCoiceChip(
                  text: "Blue",
                  selected: false,
                  onselected: (value) {},
                ),
                WCoiceChip(
                  text: "Orange",
                  selected: false,
                  onselected: (value) {},
                ),
              ],
            ),
          ],
        ),
        // Atrributes sizes
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WSectionHeading(title: "Sizes", showActionButton: false),
            SizedBox(height: WSizes.spaceBtwItems / 2),
            Wrap(
              spacing: WSizes.sm,
              children: [
                WCoiceChip(
                  text: "Small",
                  selected: true,
                  onselected: (value) {},
                ),
                WCoiceChip(
                  text: "Medium",
                  selected: false,
                  onselected: (value) {},
                ),
                WCoiceChip(
                  text: "Large",
                  selected: false,
                  onselected: (value) {},
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
