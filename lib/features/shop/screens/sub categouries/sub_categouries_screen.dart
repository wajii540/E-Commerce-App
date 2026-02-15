import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/product/productcart/product_cart_horizantal.dart';
import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class SubCategouriesScreen extends StatelessWidget {
  const SubCategouriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Scaffold(
      // [appbar]
      appBar: WAppBar(
        showBackArrow: true,
        title: Text(
          "Sports",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      // [body]
      body: SingleChildScrollView(
        child: Padding(
          padding: WPadding.screenPadding,
          child: Column(
            children: [
              // sub categouries
              WSectionHeading(
                title: "Sports Shoes",
                showActionButton: true,
                onpressed: () {},
              ),
              SizedBox(height: WSizes.spaceBtwItems / 2),

              // Horizantal product card
              SizedBox(
                height: 120,
                child: ListView.separated(
                  separatorBuilder:
                      (context, index) => SizedBox(width: WSizes.spaceBtwItems),
                  itemCount: 10,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return WProductCartHorizantal();
                  },
                ),
              ),

              // sub categouries
              WSectionHeading(
                title: "Sports Shoes",
                showActionButton: true,
                onpressed: () {},
              ),
              SizedBox(height: WSizes.spaceBtwItems / 2),

              // Horizantal product card
              SizedBox(
                height: 120,
                child: ListView.separated(
                  separatorBuilder:
                      (context, index) => SizedBox(width: WSizes.spaceBtwItems),
                  itemCount: 10,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return WProductCartHorizantal();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
