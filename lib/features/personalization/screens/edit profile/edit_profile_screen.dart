import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/text/section_heading.dart';
import 'package:e_commerce_app/features/personalization/screens/edit%20profile/widget/user_detail_Row.dart';
import 'package:e_commerce_app/features/personalization/screens/edit%20profile/widget/user_profile_edit_icon.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WAppBar(
        showBackArrow: true,
        title: Text(
          "Edit Profile",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: WPadding.screenPadding,
          child: Column(
            children: [
              // userimage with edit icon
              WProfileWitthEditIcon(),
              SizedBox(height: WSizes.spaceBtwSections),

              Divider(),
              SizedBox(height: WSizes.spaceBtwSections),

              // Acount setting heading
              WSectionHeading(
                title: "Account Setting",
                showActionButton: false,
              ),
              UserDetailRow(title: "Name", value: "Unknow Pro", ontap: () {}),
              UserDetailRow(
                title: "Username",
                value: "unknow_pro111",
                ontap: () {},
              ),
              SizedBox(height: WSizes.spaceBtwItems),

              Divider(),
              SizedBox(height: WSizes.spaceBtwSections),

              // Profile setting heading
              WSectionHeading(
                title: "Profile Setting",
                showActionButton: false,
              ),
              UserDetailRow(
                title: "User ID",
                value: "232345",
                ontap: () {},
                icon: Iconsax.copy4,
              ),
              UserDetailRow(
                title: "EMail",
                value: "unknowpro@gmail,con",
                ontap: () {},
              ),
              UserDetailRow(
                title: "Phone Number",
                value: "+921234567890",
                ontap: () {},
              ),
              UserDetailRow(title: "Gender", value: "Male", ontap: () {}),
              SizedBox(height: WSizes.spaceBtwItems),

              Divider(),
              SizedBox(height: WSizes.spaceBtwSections / 2),

              //....close Account buton
              TextButton(
                onPressed: () {},
                child: Text(
                  "Close Account",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
