import 'package:e_commerce_app/common/widgets/button/eleveted_button.dart';
import 'package:e_commerce_app/features/authentication/screens/signup/verify_email.dart';
import 'package:e_commerce_app/features/authentication/screens/signup/widgets/privacy_checkbox.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/constants/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class WSignupForm extends StatelessWidget {
  const WSignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // firstname nad lastname
        Row(
          children: [
            Expanded(
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: UTexts.firstName,
                  prefixIcon: Icon(Iconsax.user),
                ),
              ),
            ),
            SizedBox(width: WSizes.spaceBtwItems),

            Expanded(
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: UTexts.lastName,
                  prefixIcon: Icon(Iconsax.user),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: WSizes.spaceBtwInputFields),

        // email
        TextFormField(
          decoration: InputDecoration(
            labelText: UTexts.email,
            prefixIcon: Icon(Iconsax.direct_right),
          ),
        ),
        SizedBox(height: WSizes.spaceBtwInputFields),

        // phone number
        TextFormField(
          decoration: InputDecoration(
            labelText: UTexts.phoneNumber,
            prefixIcon: Icon(Iconsax.call),
          ),
        ),
        SizedBox(height: WSizes.spaceBtwInputFields),

        // password
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Iconsax.password_check),
            labelText: UTexts.password,
            suffixIcon: Icon(Iconsax.eye),
          ),
        ),
        SizedBox(height: WSizes.spaceBtwInputFields / 2),

        // ..checkbox...
        PrivacypolicyCheckbox(),
        SizedBox(height: WSizes.spaceBtwItems),

        // signup button
        WElevetedButton(
          onPressed: () => Get.to(() => VerifyEmail()),
          child: Text(UTexts.createAccount),
        ),
      ],
    );
  }
}
