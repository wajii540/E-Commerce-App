import 'package:e_commerce_app/common/custom%20shapes/primaryheader_container.dart';
import 'package:e_commerce_app/common/widgets/images/user_profile_logo.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WProfilePrimaryHeader extends StatelessWidget {
  const WProfilePrimaryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(height: WSizes.profileprimaryHeaderHeight + 60),

        // primary heder
        WPrimaryHeaderContainer(
          height: WSizes.profileprimaryHeaderHeight,
          child: Container(),
        ),

        // user profile
        Positioned(
          bottom: 0,
          right: 0,
          left: 0,
          child: Center(child: WUserProfileLogo()),
        ),
      ],
    );
  }
}
