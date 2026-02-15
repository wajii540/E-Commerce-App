import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/button/eleveted_button.dart';
import 'package:e_commerce_app/common/widgets/screen/sucess_screen.dart';
import 'package:e_commerce_app/common/widgets/text%20field/promo_code.dart';
import 'package:e_commerce_app/features/shop/screens/cart%20screen/widgets/cart_items.dart';
import 'package:e_commerce_app/features/shop/screens/checkout/widget/biling_amount_section.dart';
import 'package:e_commerce_app/features/shop/screens/checkout/widget/billing_address_section.dart';
import 'package:e_commerce_app/features/shop/screens/checkout/widget/billing_payment_section.dart';
import 'package:e_commerce_app/navigation_menu.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Scaffold(
      // ....[appbar]....
      appBar: WAppBar(
        showBackArrow: true,
        title: Text(
          "Order Reveiw",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      // ....[body]...
      body: SingleChildScrollView(
        child: Padding(
          padding: WPadding.screenPadding,
          child: Column(
            children: [
              // items
              WCartitems(showPriceandAddandRemovebuttons: false),
              SizedBox(height: WSizes.spaceBtwSections),

              // promocode - text field
              WPromoCodeField(),
              SizedBox(height: WSizes.spaceBtwItems),

              // billing amount section
              WRoundedContainer(
                showBorder: true,
                padding: EdgeInsets.all(WSizes.md),
                backgroundColor: Colors.transparent,
                child: Column(
                  children: [
                    // amount
                    WBillinAmountSection(),
                    SizedBox(height: WSizes.spaceBtwItems),

                    // Divider
                    Divider(),

                    // payement Method
                    WBillingPaymentSection(),
                    SizedBox(height: WSizes.spaceBtwItems),

                    // Address Section
                    WBillingAddressSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // botton navigation with checkout button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(WSizes.defaultSpace),
        child: WElevetedButton(
          onPressed:
              () => Get.to(
                () => SucessScreen(
                  title: "Payment Success!",
                  subtitle: "Your item will be shipped soon!",
                  image: UImages.successfulPaymentIcon,
                  onpressed: () => Get.offAll(() => NavigationMenu()),
                ),
              ),
          child: Text("CheckOut \$263527"),
        ),
      ),
    );
  }
}
