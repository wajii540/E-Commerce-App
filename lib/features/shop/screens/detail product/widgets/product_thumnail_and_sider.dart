import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/icons/circuler_icon.dart';
import 'package:e_commerce_app/common/widgets/images/rounded_images.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WProductThumnailAndSlider extends StatelessWidget {
  const WProductThumnailAndSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Container(
      color: dark ? WColors.darkGrey : WColors.white,
      child: Stack(
        children: [
          // [image] - thumbnail
          SizedBox(
            height: 400,
            child: Padding(
              padding: const EdgeInsets.all(WSizes.productImageRadius * 2),
              child: Center(
                child: Image(image: AssetImage(UImages.productImage4a)),
              ),
            ),
          ),

          // image slide
          Positioned(
            left: WSizes.defaultSpace,
            right: 0,
            bottom: 30,
            child: SizedBox(
              height: 80,
              child: ListView.separated(
                itemCount: 5,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemBuilder:
                    (context, index) => WRoundedImages(
                      width: 80,
                      backgroundcolor: dark ? WColors.dark : WColors.white,
                      padding: EdgeInsets.all(WSizes.sm),
                      border: Border.all(color: WColors.primary),
                      imageURl: UImages.productImage2,
                    ),
                separatorBuilder:
                    (BuildContext context, int index) =>
                        SizedBox(width: WSizes.defaultSpace),
              ),
            ),
          ),
          // [appbar] back arrow and faovurite button
          WAppBar(
            showBackArrow: true,
            actions: [WCircularIcon(icon: Iconsax.heart5, color: Colors.red)],
          ),
        ],
      ),
    );
  }
}
