import 'package:e_commerce_app/common/widgets/image_text/verticalimage_text.dart';
import 'package:e_commerce_app/features/shop/screens/sub%20categouries/sub_categouries_screen.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/images.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:e_commerce_app/utils/constants/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WHomeCategories extends StatelessWidget {
  const WHomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: WSizes.spaceBtwSections),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // section heading
          Text(
            UTexts.popularCategories,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.apply(color: WColors.white),
          ),
          SizedBox(height: WSizes.spaceBtwItems),

          // categories images
          SizedBox(
            height: 80,
            child: ListView.separated(
              separatorBuilder:
                  (context, index) => SizedBox(width: WSizes.spaceBtwItems),
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index) {
                return WVerticalyImageText(
                  title: "sport categories",
                  textcolor: WColors.white,
                  image: UImages.sportsIcon,
                  onTap: () => Get.to(() => SubCategouriesScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
