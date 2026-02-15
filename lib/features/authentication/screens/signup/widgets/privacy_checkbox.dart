import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/texts.dart';
import 'package:flutter/material.dart';

class PrivacypolicyCheckbox extends StatelessWidget {
  const PrivacypolicyCheckbox({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(value: true, onChanged: (value) {}),
        RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.bodyMedium,
            children: [
              TextSpan(text: UTexts.iAgreeTo),
              TextSpan(
                text: UTexts.privacyPolicy,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: WColors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: WColors.primary,
                ),
              ),

              TextSpan(text: UTexts.and),
              TextSpan(
                text: UTexts.termsOfUse,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: WColors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: WColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
