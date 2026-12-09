import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    this.post,
    this.imageSource,
    this.icon = Icons.person_outline,
    required this.description,
  });

  final String name;
  final String? post;
  final String? imageSource;
  final IconData icon;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppAvatar(source: imageSource, radius: 19.r, icon: icon),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 16,
                  color: AppColors.black,
                  fontWeight: FontWeight.w800,
                ),
                if (post != null) ...[
                  SizedBox(height: 2.h),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: 14,
                    color: AppColors.black,
                  ),
                ],
                SizedBox(height: 2.h),
                CustomText(
                  text: description,
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Resolves an optional image source and keeps its layout when loading fails.
class AppPhoto extends StatelessWidget {
  const AppPhoto({
    super.key,
    required this.source,
    required this.fallback,
    this.semanticLabel,
  });

  final String? source;
  final Widget fallback;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final path = source?.trim();
    if (path == null || path.isEmpty) return fallback;

    final uri = Uri.tryParse(path);
    if (uri != null &&
        uri.host.isNotEmpty &&
        (uri.scheme == 'http' || uri.scheme == 'https')) {
      return Image.network(
        path,
        fit: BoxFit.cover,
        semanticLabel: semanticLabel,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }
    return Image.asset(
      path,
      fit: BoxFit.cover,
      semanticLabel: semanticLabel,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}

class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    this.source,
    required this.radius,
    this.icon = Icons.person_outline,
  });

  final String? source;
  final double radius;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox.square(
        dimension: radius * 2,
        child: AppPhoto(
          source: source,
          fallback: ColoredBox(
            color: AppColors.lightGrey,
            child: Icon(icon, size: radius, color: AppColors.facebookBlue),
          ),
        ),
      ),
    );
  }
}
