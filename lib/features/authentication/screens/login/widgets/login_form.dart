import 'package:e_commerce_app/common/widgets/button/eleveted_button.dart';
import 'package:e_commerce_app/features/authentication/screens/forget%20password/forgetpassword_screen.dart';
import 'package:e_commerce_app/features/authentication/screens/signup/signup_screen.dart';
import 'package:e_commerce_app/navigation_menu.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/constants/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:iconsax/iconsax.dart';

class WLoginForm extends StatelessWidget {
  const WLoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // email
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Iconsax.direct_right),
            labelText: UTexts.email,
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

        // remember me and forget password
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // remember me
            Row(
              children: [
                Checkbox(value: true, onChanged: (value) {}),
                Text(UTexts.rememberMe),
              ],
            ),
            // Forget password
            TextButton(
              onPressed: () => Get.to(() => ForgetpasswordScreen()),
              child: Text(UTexts.forgetPassword),
            ),
          ],
        ),
        SizedBox(height: WSizes.spaceBtwSections),

        // buttons
        WElevetedButton(
          onPressed: () => Get.to(() => NavigationMenu()),
          child: Text(UTexts.signIn),
        ),
        SizedBox(height: WSizes.spaceBtwInputFields / 2),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => Get.to(() => SignupScreen()),
            child: Text(UTexts.createAccount),
          ),
        ),
      ],
    );
  }
}
