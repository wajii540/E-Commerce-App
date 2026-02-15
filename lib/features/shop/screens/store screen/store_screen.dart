import 'package:e_commerce_app/common/widgets/appbar/tabbar.dart';
import 'package:e_commerce_app/common/widgets/brands/brands_card.dart';
import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/features/shop/screens/brands/all_brand_screen.dart';
import 'package:e_commerce_app/features/shop/screens/store%20screen/widgets/categories_tab.dart';
import 'package:e_commerce_app/features/shop/screens/store%20screen/widgets/store_primary_header.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                expandedHeight: 350,
                pinned: true,
                floating: false,
                flexibleSpace: SingleChildScrollView(
                  child: Column(
                    children: [
                      // primary header
                      WStorePrimaryHeader(),
                      SizedBox(height: WSizes.spaceBtwItems / 2),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: WSizes.defaultSpace,
                        ),
                        child: Column(
                          children: [
                            // brand heading
                            WSectionHeading(
                              title: "Brands",
                              onpressed: () => Get.to(() => AllBrandScreen()),
                            ),

                            // brand carts
                            SizedBox(
                              height: 70.0,
                              child: ListView.separated(
                                separatorBuilder:
                                    (context, index) =>
                                        SizedBox(width: WSizes.spaceBtwItems),
                                itemCount: 10,
                                scrollDirection: Axis.horizontal,
                                shrinkWrap: true,
                                itemBuilder:
                                    (context, index) => SizedBox(
                                      height: WSizes.brandcardwidth,
                                      child: WBrandCard(),
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                bottom: WTabBar(
                  tab: [
                    Tab(child: Text("Sports")),
                    Tab(child: Text("Clothes")),
                    Tab(child: Text("Furniture")),
                    Tab(child: Text("Electronic")),
                    Tab(child: Text("Cosmentic")),
                  ],
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              WCategoriesTAb(),
              WCategoriesTAb(),
              WCategoriesTAb(),
              WCategoriesTAb(),
              WCategoriesTAb(),
            ],
          ),
        ),
      ),
    );
  }
}
