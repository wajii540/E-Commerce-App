import 'package:e_commerce_app/common/custom%20shapes/rounded_container.dart';
import 'package:e_commerce_app/common/widgets/images/rounded_images.dart';
import 'package:e_commerce_app/common/widgets/text/brand_title_with_verify_icons.dart';
import 'package:e_commerce_app/utils/constants/enums.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WBrandCard extends StatelessWidget {
  const WBrandCard({super.key, this.showborder = true, this.ontap});
  final bool showborder;
  final VoidCallback? ontap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: WRoundedContainer(
        // width: WSizes.brandcardwidth,
        height: WSizes.brandcardheight,
        showBorder: showborder,
        backgroundColor: Colors.transparent,
        padding: EdgeInsets.all(WSizes.sm),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // image
            Flexible(
              child: WRoundedImages(
                imageURl: UImages.bataLogo,
                width: 60,
                height: 60,
                backgroundcolor: Colors.transparent,
              ),
            ),
            SizedBox(width: WSizes.spaceBtwItems / 2),
            //  verify icon
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                WBrandTitleWithVerifyIcons(
                  title: "Bata",
                  brandTextSize: TextSizes.large,
                ),
                Text(
                  "172 Product",
                  style: Theme.of(context).textTheme.labelMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
