import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/button/eleveted_button.dart';
import 'package:e_commerce_app/common/widgets/screen/sucess_screen.dart';
import 'package:e_commerce_app/features/authentication/screens/signup/signup_screen.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/constants/texts.dart';
import 'package:e_commerce_app/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class VerifyEmail extends StatelessWidget {
  const VerifyEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.offAll(() => SignupScreen()),
            icon: Icon(Icons.clear),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: WPadding.screenPadding,
          child: Column(
            children: [
              // ....image...
              Image.asset(
                UImages.mailSentImage,
                height: UDeviceHelper.getScreenHeight(context) * 0.4,
              ),

              // ...text...
              Text(
                UTexts.verifyEmailTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: WSizes.spaceBtwItems / 2),
              Text(
                "unknowpro@gmail.com",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: WSizes.spaceBtwItems / 2),
              Text(
                UTexts.verifyEmailSubTitle,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: WSizes.spaceBtwSections),
              // ...button...
              WElevetedButton(
                onPressed:
                    () => Get.to(
                      () => SucessScreen(
                        title: UTexts.accountCreatedTitle,
                        subtitle: UTexts.accountCreatedSubTitle,
                        image: UImages.accountCreatedImage,
                        onpressed: () {},
                      ),
                    ),
                child: Text(UTexts.uContinue),
              ),

              // ...resend button...
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  child: Text(UTexts.resendEmail),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
