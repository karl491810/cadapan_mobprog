import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 19.r,
            backgroundColor: AppColors.lightGrey,
            foregroundColor: AppColors.facebookBlue,
            child: Icon(Icons.person_outline, size: 22.sp),
          ),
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
                SizedBox(height: 2.h),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: 14,
                  color: AppColors.black,
                ),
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
