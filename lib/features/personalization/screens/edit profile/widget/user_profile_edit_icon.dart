import 'package:e_commerce_app/common/widgets/icons/circuler_icon.dart';
import 'package:e_commerce_app/common/widgets/images/user_profile_logo.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WProfileWitthEditIcon extends StatelessWidget {
  const WProfileWitthEditIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ....user profile
        Center(child: WUserProfileLogo()),

        Positioned(
          bottom: 0,
          top: 0,
          right: 0,
          left: 0,
          child: Center(child: WCircularIcon(icon: Iconsax.edit)),
        ),
      ],
    );
  }
}
