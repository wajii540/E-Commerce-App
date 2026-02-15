import 'package:flutter/material.dart';

class WSectionHeading extends StatelessWidget {
  const WSectionHeading({
    super.key,
    required this.title,
    this.buttontitle = "View All",
    this.onpressed,
    this.showActionButton = true,
  });
  final String title, buttontitle;
  final VoidCallback? onpressed;
  final bool showActionButton;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (showActionButton)
          TextButton(onPressed: onpressed, child: Text(buttontitle)),
      ],
    );
  }
}
