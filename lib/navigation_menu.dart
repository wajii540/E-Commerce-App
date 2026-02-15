import 'package:e_commerce_app/features/personalization/screens/profile/profile_screen.dart';
import 'package:e_commerce_app/features/shop/screens/home%20Screen/home_screen.dart';
import 'package:e_commerce_app/features/shop/screens/store%20screen/store_screen.dart';
import 'package:e_commerce_app/features/shop/screens/whishlist%20screen/whishlist_screen.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    bool dark = WHelperFunction.isDarkMode(context);
    return Scaffold(
      body: Obx(() => controller.screens[controller.selectedindex.value]),

      bottomNavigationBar: Obx(
        () => NavigationBar(
          elevation: 0,
          backgroundColor: dark ? WColors.dark : WColors.light,
          indicatorColor:
              dark
                  ? WColors.light.withValues(alpha: 0.3)
                  : WColors.dark.withValues(alpha: 0.3),
          selectedIndex: controller.selectedindex.value,
          onDestinationSelected: (index) {
            controller.selectedindex.value = index;
          },
          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: "Home"),
            NavigationDestination(icon: Icon(Iconsax.shop), label: "Store"),
            NavigationDestination(
              icon: Icon(Iconsax.heart),
              label: "Whishlist",
            ),
            NavigationDestination(icon: Icon(Iconsax.user), label: "Profile"),
          ],
        ),
      ),
    );
  }
}

class NavigationController extends GetxController {
  static NavigationController get instance => Get.find();
  RxInt selectedindex = 0.obs;

  List<Widget> screens = [
    HomeScreen(),
    StoreScreen(),
    WhishlistScreen(),
    ProfileScreen(),
  ];
}
