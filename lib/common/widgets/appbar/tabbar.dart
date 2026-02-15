import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/helpers/device_helpers.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class WTabBar extends StatelessWidget implements PreferredSizeWidget {
  const WTabBar({super.key, required this.tab});

  final List<Widget> tab;
  @override
  Widget build(BuildContext context) {
    final dark = WHelperFunction.isDarkMode(context);
    return Material(
      color: dark ? WColors.dark : WColors.white,
      child: TabBar(
        isScrollable: true,
        labelColor: dark ? WColors.light : WColors.primary,
        unselectedLabelColor: WColors.darkGrey,
        indicatorColor: WColors.primary,
        tabs: tab,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(UDeviceHelper.getAppBarHeight());
}
