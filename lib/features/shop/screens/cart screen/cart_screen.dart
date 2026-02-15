import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/button/eleveted_button.dart';
import 'package:e_commerce_app/features/shop/screens/cart%20screen/widgets/cart_items.dart';
import 'package:e_commerce_app/features/shop/screens/checkout/checkout_screen.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Scaffold(
      // ...[appabar]....
      appBar: WAppBar(
        showBackArrow: true,
        title: Text("Cart", style: Theme.of(context).textTheme.headlineMedium),
      ),

      // ...[body]....
      body: Padding(padding: WPadding.screenPadding, child: WCartitems()),

      // botton navigation with checkout button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(WSizes.defaultSpace),
        child: WElevetedButton(
          onPressed: () => Get.to(() => CheckoutScreen()),
          child: Text("CheckOut \$263527"),
        ),
      ),
    );
  }
}
