import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/product/sorttable_products.dart';
import 'package:flutter/material.dart';

class AllProductScreen extends StatelessWidget {
  const AllProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WAppBar(
        showBackArrow: true,
        title: Text(
          "Popular Product",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: WPadding.screenPadding,
          child: WSortableProducts(),
        ),
      ),
    );
  }
}
