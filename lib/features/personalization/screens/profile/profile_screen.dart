import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/features/authentication/screens/login/login.dart';
import 'package:e_commerce_app/features/personalization/screens/address/address_screen.dart';
import 'package:e_commerce_app/features/personalization/screens/profile/widgets/profile_primaryheader.dart';
import 'package:e_commerce_app/features/personalization/screens/profile/widgets/setting_menu_tile.dart';
import 'package:e_commerce_app/features/personalization/screens/profile/widgets/user_profile_tile.dart';
import 'package:e_commerce_app/features/shop/screens/order%20screen/order_screen.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // primary header
            WProfilePrimaryHeader(),

            Padding(
              padding: const EdgeInsets.all(WSizes.defaultSpace),
              child: Column(
                children: [
                  // user profile detail
                  UserProfileTile(),
                  SizedBox(height: WSizes.spaceBtwItems),

                  // Account setting heading
                  WSectionHeading(
                    title: "Account Setting",
                    showActionButton: false,
                  ),

                  // setting menu
                  SettingMenuTile(
                    title: "My Addresses",
                    subtitle: "Set shopping delivery addreses",
                    icon: Iconsax.home,
                    ontap: () => Get.to(() => AddressScreen()),
                  ),
                  SettingMenuTile(
                    title: "My Cart",
                    subtitle: "Add, remove product and move to checkout",
                    icon: Iconsax.shopping_cart,
                    ontap: () {},
                  ),
                  SettingMenuTile(
                    title: "My Order",
                    subtitle: "In-progress and Completed Order",
                    icon: Iconsax.bag_tick,
                    ontap: () => Get.to(() => OrderScreen()),
                  ),
                  SizedBox(height: WSizes.spaceBtwSections),

                  // logot button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Get.offAll(() => LoginScreen()),
                      child: Text("Logout"),
                    ),
                  ),
                  SizedBox(height: WSizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
