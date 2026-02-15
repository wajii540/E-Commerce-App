import 'package:e_commerce_app/common/custom%20shapes/primaryheader_container.dart';
import 'package:e_commerce_app/common/widgets/layout/grid_layout.dart';
import 'package:e_commerce_app/common/widgets/product/productcart/product_cart_vertical.dart';
import 'package:e_commerce_app/common/widgets/text%20field/searchbar.dart';
import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/features/shop/controller/home/home_controller.dart';
import 'package:e_commerce_app/features/shop/screens/all%20product%20screen/all_product_screen.dart';
import 'package:e_commerce_app/features/shop/screens/home%20Screen/widgets/home_appbar.dart';
import 'package:e_commerce_app/features/shop/screens/home%20Screen/widgets/home_categories.dart';
import 'package:e_commerce_app/features/shop/screens/home%20Screen/widgets/promo_slider.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final controller = Get.put(HomeController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // .....upper parts
            Stack(
              children: [
                SizedBox(height: WSizes.primaryHeaderHeight + 10),

                //  primary header
                WPrimaryHeaderContainer(
                  height: WSizes.primaryHeaderHeight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // appbar
                      WHomeAppBar(),
                      SizedBox(height: WSizes.spaceBtwSections),

                      // home categories
                      WHomeCategories(),
                    ],
                  ),
                ),

                //  search bar
                WSearchBar(),
              ],
            ),

            // ...lower parts...
            Padding(
              padding: const EdgeInsets.all(WSizes.defaultSpace),
              child: Column(
                children: [
                  // banners
                  WPromoSlider(
                    banners: [
                      UImages.homeBanner1,
                      UImages.homeBanner2,
                      UImages.homeBanner3,
                      UImages.homeBanner4,
                      UImages.homeBanner5,
                    ],
                  ),
                  SizedBox(height: WSizes.spaceBtwSections),

                  // section heading
                  WSectionHeading(
                    title: "Popular product",
                    onpressed: () => Get.to(() => AllProductScreen()),
                  ),
                  SizedBox(height: WSizes.spaceBtwItems),

                  // grid view product cart
                  WGridLayout(
                    itemCount: 10,
                    itemBuilder: (BuildContext context, int index) {
                      return WProductCartVertical();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
