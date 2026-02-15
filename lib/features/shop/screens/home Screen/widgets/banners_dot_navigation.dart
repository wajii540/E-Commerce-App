import 'package:e_commerce_app/features/shop/controller/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannersDotNaigation extends StatelessWidget {
  const BannersDotNaigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.instance;
    return Obx(
      () => SmoothPageIndicator(
        count: 5,
        effect: ExpandingDotsEffect(dotHeight: 6),
        controller: PageController(initialPage: controller.currentIndex.value),
      ),
    );
  }
}
