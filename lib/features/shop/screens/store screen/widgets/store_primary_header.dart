import 'package:e_commerce_app/common/custom%20shapes/primaryheader_container.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/common/widgets/product/cart/cart_counter.dart';
import 'package:e_commerce_app/common/widgets/text%20field/searchbar.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WStorePrimaryHeader extends StatelessWidget {
  const WStorePrimaryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(height: WSizes.storeprimaryHeaderHeight + 10),

        //  primary header
        WPrimaryHeaderContainer(
          height: WSizes.storeprimaryHeaderHeight,
          child: WAppBar(
            title: Text(
              "Store",
              style: Theme.of(
                context,
              ).textTheme.headlineMedium!.apply(color: WColors.light),
            ),
            actions: [WCartCountericon()],
          ),
        ),

        //  search bar
        WSearchBar(),
      ],
    );
  }
}
