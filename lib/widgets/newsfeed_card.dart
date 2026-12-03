import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

// One post in the newsfeed: avatar, name, date, post text,
// an optional image, and the like, comment, and share row.

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    this.imageAsset,
    required this.onLike,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final int comments;
  final int shares;
  final String? imageAsset;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    final asset = imageAsset;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      surfaceTintColor: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar, name, and date.
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGrey,
                  child: const Icon(
                    Icons.person_outline,
                    color: AppColors.facebookBlue,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: authorName,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                      CustomText(
                        text: date,
                        fontSize: 13,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            // Post text.
            CustomText(text: text, color: AppColors.black),
            if (asset != null) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  asset,
                  semanticLabel: 'Photo shared by $authorName',
                  width: double.infinity,
                  height: 200.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: const CustomText(
                      text: 'Photo unavailable',
                      color: AppColors.grey,
                    ),
                  ),
                ),
              ),
            ],
            SizedBox(height: 10.h),
            // Likes, comments, and shares.
            Row(
              children: [
                const Icon(Icons.thumb_up, color: AppColors.facebookBlue, size: 18),
                SizedBox(width: 4.w),
                CustomText(text: '$likes'),
                SizedBox(width: 10.w),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: CustomText(
                      text: '$comments comments   $shares shares',
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(),
            // Like, Comment, and Share buttons.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Flexible(
                  child: _ActionButton(
                    icon: Icons.thumb_up_outlined,
                    label: 'Like',
                    onTap: onLike,
                  ),
                ),
                Flexible(
                  child: _ActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onTap: () {},
                  ),
                ),
                Flexible(
                  child: _ActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onTap: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            // Write a comment field.
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// A small like, comment, or share button.
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.grey, size: 20),
          SizedBox(width: 6.w),
          Flexible(
            child: CustomText(text: label, color: AppColors.grey),
          ),
        ],
      ),
    );
  }
}
