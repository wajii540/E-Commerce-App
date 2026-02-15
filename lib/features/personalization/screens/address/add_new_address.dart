import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/button/eleveted_button.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ...appbar...
      appBar: WAppBar(
        showBackArrow: true,
        title: Text(
          "Add new Address",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: Padding(
        padding: WPadding.screenPadding,
        child: Column(
          children: [
            // Name
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.user),
                labelText: "Name",
              ),
            ),
            SizedBox(height: WSizes.spaceBtwInputFields),

            // phone Number
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.mobile),
                labelText: "Phone Number",
              ),
            ),
            SizedBox(height: WSizes.spaceBtwInputFields),
            // street& pstal code
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.building_31),
                      labelText: "Street",
                    ),
                  ),
                ),
                SizedBox(width: WSizes.spaceBtwInputFields),

                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.code),
                      labelText: "Postal Code",
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: WSizes.spaceBtwInputFields),

            // city & state
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.building),
                      labelText: "City",
                    ),
                  ),
                ),
                SizedBox(width: WSizes.spaceBtwInputFields),

                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.activity),
                      labelText: "State",
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: WSizes.spaceBtwInputFields),

            // country
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.global),
                labelText: "Country",
              ),
            ),
            SizedBox(height: WSizes.spaceBtwSections),

            // [save] elevated button
            WElevetedButton(onPressed: () {}, child: Text("Save")),
          ],
        ),
      ),
    );
  }
}
