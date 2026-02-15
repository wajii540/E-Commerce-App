import 'package:e_commerce_app/common/style/padding.dart';
import 'package:e_commerce_app/common/widgets/appbar/appabr.dart';
import 'package:e_commerce_app/features/shop/screens/order%20screen/widget/order_list.dart';

import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //.... [appbar]....
      appBar: WAppBar(
        showBackArrow: true,
        title: Text(
          "My Orders",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: Padding(padding: WPadding.screenPadding, child: WOrderList()),
    );
  }
}
