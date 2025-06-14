import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class AppImageViewer extends StatelessWidget {
  const AppImageViewer(
    this.imageUrl, {
    super.key,
    this.height = 100,
    this.width = 100,
    this.placeholderWidget,
    this.errorWidget,
    this.fit,
  });

  final double? height, width;
  final String imageUrl;
  final Widget? placeholderWidget, errorWidget;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      height: height,
      width: width,
      fit: fit ?? BoxFit.cover,
      placeholder: (_, _) => _buildImg(child: Center(child: placeholderWidget ?? CircularProgressIndicator())),
      errorWidget: (_, _, _) => _buildImg(child: errorWidget ?? Image.asset('assets/images/mediacontrol.png')),
    );
  }

  SizedBox _buildImg({required Widget child}) {
    return SizedBox(height: height, child: ColoredBox(color: Colors.grey.shade300, child: child));
  }
}
