import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce_app/common/widgets/images/rounded_images.dart';
import 'package:e_commerce_app/features/shop/controller/home/home_controller.dart';
import 'package:e_commerce_app/features/shop/screens/home%20Screen/widgets/banners_dot_navigation.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WPromoSlider extends StatelessWidget {
  const WPromoSlider({super.key, required this.banners});
  final List<String> banners;

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.instance;
    return Column(
      children: [
        // slider
        CarouselSlider(
          items:
              banners
                  .map((banners) => WRoundedImages(imageURl: banners))
                  .toList(),
          options: CarouselOptions(
            viewportFraction: 1,
            onPageChanged: (index, reason) => controller.onPageChanged(index),
          ),
          carouselController: controller.carouselController,
        ),
        SizedBox(height: WSizes.spaceBtwItems),

        BannersDotNaigation(),
      ],
    );
  }
}
