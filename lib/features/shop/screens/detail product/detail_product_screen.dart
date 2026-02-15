import 'package:e_commerce_app/common/widgets/button/eleveted_button.dart';
import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/features/shop/screens/detail%20product/widgets/bottom_add_to_cart.dart';
import 'package:e_commerce_app/features/shop/screens/detail%20product/widgets/product_attributes.dart';
import 'package:e_commerce_app/features/shop/screens/detail%20product/widgets/product_meta_data.dart';
import 'package:e_commerce_app/features/shop/screens/detail%20product/widgets/product_thumnail_and_sider.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class DetailProductScreen extends StatelessWidget {
  const DetailProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Scaffold(
      // ..body
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ...productimage with slider.....
            WProductThumnailAndSlider(),

            // ...product detail....
            Padding(
              padding: const EdgeInsets.all(WSizes.defaultSpace),
              child: Column(
                children: [
                  // price, title, stack and brand
                  WProductMetaData(),
                  SizedBox(height: WSizes.spaceBtwSections),

                  // Attributes
                  ProductAttributes(),
                  SizedBox(height: WSizes.spaceBtwSections),

                  // Checkout button
                  WElevetedButton(onPressed: () {}, child: Text("Checkout")),
                  SizedBox(height: WSizes.spaceBtwSections),

                  // description
                  WSectionHeading(title: "Decription", showActionButton: false),
                  SizedBox(height: WSizes.spaceBtwItems),

                  ReadMoreText(
                    "This is a product description of BATA brand shoes. There are more things that can be added but I’m This is a product description of BATA brand shoes. There are more things that can be added but I’m ",
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: "Show more",
                    trimExpandedText: "Less",
                    moreStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                    lessStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: WSizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
      // ....bottom navigation.....
      bottomNavigationBar: WBottomAddToCart(),
    );
  }
}
