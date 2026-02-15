import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/brands/brands_card.dart';
import 'package:e_commerce_app/common/widgets/layout/grid_layout.dart';
import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/features/shop/screens/brands/brand_product_screen.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class AllBrandScreen extends StatelessWidget {
  const AllBrandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WAppBar(
        showBackArrow: true,
        title: Text("Brand", style: Theme.of(context).textTheme.headlineMedium),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: WPadding.screenPadding,
          child: Column(
            children: [
              // text brand heading
              WSectionHeading(title: "Brands", showActionButton: false),
              SizedBox(height: WSizes.spaceBtwItems),

              // list of brand
              WGridLayout(
                itemCount: 10,
                itemBuilder:
                    (context, index) => WBrandCard(
                      ontap: () => Get.to(() => BrandProductScreen()),
                    ),
                mainAxisExtent: 80,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
