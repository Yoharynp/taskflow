import 'package:flutter/material.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';
import 'package:taskflow/src/core/constants/app_text_styles.dart';

class UserAvatar extends StatelessWidget {
  final String initials;
  final double size;
  final String? imageUrl;
  final Color backgroundColor;

  const UserAvatar({
    required this.initials,
    this.size = 32.0,
    this.imageUrl,
    this.backgroundColor = AppColors.primaryPurple,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        image: imageUrl != null
            ? DecorationImage(
                image: NetworkImage(imageUrl!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      alignment: Alignment.center,
      child: imageUrl == null
          ? Text(
              initials,
              style: AppTextStyles.caption.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: size * 0.4,
              ),
            )
          : null,
    );
  }
}
