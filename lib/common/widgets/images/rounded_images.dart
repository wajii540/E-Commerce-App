import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class WRoundedImages extends StatelessWidget {
  const WRoundedImages({
    super.key,
    required this.imageURl,
    this.width,
    this.height,
    this.applyImagesRadius = true,
    this.border,
    this.backgroundcolor,
    this.fit = BoxFit.contain,
    this.padding,
    this.isNetworkImage = false,
    this.onpressed,
    this.borderradius = WSizes.md,
  });
  final String imageURl;
  final double? width, height;
  final bool applyImagesRadius;
  final BoxBorder? border;
  final Color? backgroundcolor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onpressed;
  final double borderradius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpressed,
      child: Container(
        height: height,
        width: width,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          color: backgroundcolor,
          borderRadius: BorderRadiusGeometry.circular(borderradius),
        ),
        child: ClipRRect(
          borderRadius:
              applyImagesRadius
                  ? BorderRadiusGeometry.circular(borderradius)
                  : BorderRadius.zero,
          child: Image(
            image:
                isNetworkImage ? NetworkImage(imageURl) : AssetImage(imageURl),
            fit: fit,
          ),
        ),
      ),
    );
  }
}
