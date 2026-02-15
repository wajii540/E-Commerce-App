import 'package:e_commerce_app/common/widgets/button/eleveted_button.dart';
import 'package:e_commerce_app/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController.instance;
    return Positioned(
      right: 15,
      left: 15,
      bottom: WSizes.spaceBtwItems,
      child: WElevetedButton(
        onPressed: () => controller.nextPage(),
        child: Obx(
          () =>
              Text(controller.currentIndex.value == 2 ? "Get Started" : "Next"),
        ),
      ),
    );
  }
}
