import 'package:e_commerce_app/common/widgets/layout/grid_layout.dart';
import 'package:e_commerce_app/common/widgets/product/productcart/product_cart_vertical.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WSortableProducts extends StatelessWidget {
  const WSortableProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // filter field
        DropdownButtonFormField(
          onChanged: (value) {},
          decoration: InputDecoration(prefixIcon: Icon(Iconsax.sort)),
          items:
              ["Name", "Lower Price", "Higher Price", "Sale", "Newest"].map((
                filter,
              ) {
                return DropdownMenuItem(value: filter, child: Text(filter));
              }).toList(),
        ),
        SizedBox(height: WSizes.spaceBtwItems),

        // product
        WGridLayout(
          itemCount: 10,
          itemBuilder: (context, index) => WProductCartVertical(),
        ),
      ],
    );
  }
}
