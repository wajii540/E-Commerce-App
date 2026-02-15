import 'package:e_commerce_app/common/widgets/images/circular_image.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:flutter/material.dart';

class WUserProfileLogo extends StatelessWidget {
  const WUserProfileLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return WCircularImage(
      image: UImages.profileIcon,
      height: 120,
      width: 120,
      borderWidth: 5.0,
      padding: 0,
      showBorder: true,
    );
  }
}
