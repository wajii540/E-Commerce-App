import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/button/social_button.dart';
import 'package:e_commerce_app/common/widgets/login_signup/form_divider.dart';
import 'package:e_commerce_app/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/constants/texts.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: WPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ...Header....
              Text(
                UTexts.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: WSizes.spaceBtwItems),

              // ...Signup Form...
              WSignupForm(),
              SizedBox(height: WSizes.spaceBtwSections),

              // ...divider...
              WLoginDivider(title: UTexts.orSignupWith),
              SizedBox(height: WSizes.spaceBtwSections),

              // ...social button...
              WLoginSocialButton(),
            ],
          ),
        ),
      ),
    );
  }
}
