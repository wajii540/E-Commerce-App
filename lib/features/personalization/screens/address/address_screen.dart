import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/features/personalization/screens/address/add_new_address.dart';
import 'package:e_commerce_app/features/personalization/screens/address/widget/single%20_address.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // /......[app bar]....
      appBar: WAppBar(
        showBackArrow: true,
        title: Text(
          "Addresses",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      // ..... body.....
      body: SingleChildScrollView(
        child: Padding(
          padding: WPadding.screenPadding,
          child: Column(
            children: [
              WSingleAddress(isSeleted: true),
              SizedBox(height: WSizes.spaceBtwItems),

              WSingleAddress(isSeleted: false),
            ],
          ),
        ),
      ),

      // floating action button
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => AddNewAddressScreen()),
        backgroundColor: WColors.primary,
        child: Icon(Iconsax.add, color: WColors.white),
      ),
    );
  }
}
