import 'package:flutter/material.dart';

class WproductPriceText extends StatelessWidget {
  const WproductPriceText({
    super.key,
    this.currentSign = "\$",
    required this.price,
    this.maxline = 1,
    this.isLarge = false,
    this.lineThrough = false,
  });
  final String currentSign, price;
  final int maxline;
  final bool isLarge, lineThrough;

  @override
  Widget build(BuildContext context) {
    return Text(
      currentSign + price,
      style:
          isLarge
              ? Theme.of(context).textTheme.headlineMedium!.apply(
                decoration: lineThrough ? TextDecoration.lineThrough : null,
              )
              : Theme.of(context).textTheme.titleLarge!.apply(
                decoration: lineThrough ? TextDecoration.lineThrough : null,
              ),
      maxLines: maxline,
      overflow: TextOverflow.ellipsis,
    );
  }
}
