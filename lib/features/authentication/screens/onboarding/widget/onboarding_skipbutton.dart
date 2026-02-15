import 'package:e_commerce_app/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController.instance;
    return Obx(
      () =>
          controller.currentIndex.value == 2
              ? SizedBox()
              : Positioned(
                top: UDeviceHelper.getAppBarHeight(),
                right: 0,
                child: TextButton(
                  onPressed: () => controller.skipPage(),
                  style: TextButton.styleFrom(foregroundColor: WColors.primary),
                  child: const Text("Skip"),
                ),
              ),
    );
  }
}
