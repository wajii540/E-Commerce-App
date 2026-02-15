import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/button/eleveted_button.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/constants/texts.dart';
import 'package:e_commerce_app/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';

class SucessScreen extends StatelessWidget {
  const SucessScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.onpressed,
  });
  final String title, subtitle, image;
  final VoidCallback onpressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      body: Padding(
        padding: WPadding.screenPadding,
        child: Column(
          children: [
            Image.asset(
              image,
              height: UDeviceHelper.getScreenHeight(context) * 0.4,
            ),
            SizedBox(height: WSizes.spaceBtwItems),

            // ...text...
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: WSizes.spaceBtwItems / 2),

            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: WSizes.spaceBtwSections),
            // ...button...
            WElevetedButton(
              onPressed: onpressed,
              child: Text(UTexts.uContinue),
            ),
          ],
        ),
      ),
    );
  }
}
