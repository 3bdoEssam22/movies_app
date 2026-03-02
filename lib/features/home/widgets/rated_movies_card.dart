import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

class RatedMoviescard extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  const RatedMoviescard({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 100.w,
      height: height ?? 146.h,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r)),
      child: CachedNetworkImage(imageUrl: imageUrl, fit: BoxFit.cover),
    );
  }
}
