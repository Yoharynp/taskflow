import 'package:flutter/material.dart';

import 'package:taskflow/src/core/constants/app_sizes.dart';
import 'package:taskflow/src/core/constants/app_text_styles.dart';
import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';

class TagChip extends StatelessWidget {
  final TaskTag tag;
  
  const TagChip({required this.tag, super.key});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.s8,
        vertical: AppSizes.s4,
      ),
      decoration: BoxDecoration(
        color: tag.color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(AppSizes.radiusS),
        border: Border.all(
          color: tag.color.withValues(alpha: 0.4),
          width: 1,
        ),
      ),
      child: Text(
        tag.label,
        style: AppTextStyles.caption.copyWith(
          color: tag.color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
