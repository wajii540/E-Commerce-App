import 'package:e_commerce_app/common/widgets/brands/brand_showcase.dart';
import 'package:e_commerce_app/common/widgets/layout/grid_layout.dart';
import 'package:e_commerce_app/common/widgets/product/productcart/product_cart_vertical.dart';
import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WCategoriesTAb extends StatelessWidget {
  const WCategoriesTAb({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: WSizes.defaultSpace),
          child: Column(
            children: [
              // brand Shoecase
              WBrandShowcase(
                images: [
                  UImages.productImage47,
                  UImages.productImage5,
                  UImages.productImage44,
                ],
              ),

              WBrandShowcase(
                images: [
                  UImages.productImage47,
                  UImages.productImage5,
                  UImages.productImage44,
                ],
              ),
              SizedBox(height: WSizes.spaceBtwSections),

              WSectionHeading(title: "You might like", onpressed: () {}),

              WGridLayout(
                itemCount: 4,
                itemBuilder: (context, index) => WProductCartVertical(),
              ),

              SizedBox(height: WSizes.spaceBtwSections),
            ],
          ),
        ),
      ],
    );
  }
}
