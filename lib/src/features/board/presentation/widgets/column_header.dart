import 'package:flutter/material.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';
import 'package:taskflow/src/core/constants/app_sizes.dart';
import 'package:taskflow/src/core/constants/app_text_styles.dart';
import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';

class ColumnHeader extends StatelessWidget {
  final String title;
  final int taskCount;
  final TaskStatus status;
  
  const ColumnHeader({
    required this.title,
    required this.taskCount,
    required this.status,
    super.key,
  });
  
  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.backlog:
        return Colors.grey;
      case TaskStatus.todo:
        return AppColors.primaryBlue;
      case TaskStatus.inProgress:
        return AppColors.primaryPurple;
      case TaskStatus.inReview:
        return AppColors.tagFeature;
      case TaskStatus.completed:
        return AppColors.tagFrontend;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.s16),
      child: Row(
        children: [
          // Status Dot
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: _getStatusColor(status),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSizes.s8),
          
          Text(
            title,
            style: AppTextStyles.h6.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.s8,
              vertical: AppSizes.s4,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(AppSizes.radiusS),
            ),
            child: Text(
              '$taskCount',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
