import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/brands/brands_card.dart';
import 'package:e_commerce_app/common/widgets/product/sorttable_products.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class BrandProductScreen extends StatelessWidget {
  const BrandProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WAppBar(
        showBackArrow: true,
        title: Text("Bata", style: Theme.of(context).textTheme.headlineMedium),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: WPadding.screenPadding,
          child: Column(
            children: [
              // brands
              SizedBox(width: 400, child: WBrandCard()),
              SizedBox(height: WSizes.spaceBtwItems),

              // brand product
              WSortableProducts(),
            ],
          ),
        ),
      ),
    );
  }
}
