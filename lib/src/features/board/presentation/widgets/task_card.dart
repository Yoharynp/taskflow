import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';
import 'package:taskflow/src/core/constants/app_sizes.dart';
import 'package:taskflow/src/core/constants/app_text_styles.dart';
import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';
import 'package:taskflow/src/shared/widgets/tag_chip.dart';
import 'package:taskflow/src/shared/widgets/user_avatar.dart';
import 'package:taskflow/src/features/task_detail/presentation/widgets/task_detail_modal.dart';
import 'package:taskflow/src/shared/utils/dialog_utils.dart';

class TaskCard extends StatefulWidget {
  final TaskEntity task;
  
  const TaskCard({required this.task, super.key});
  
  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool _isHovering = false;
  
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: Draggable<TaskEntity>(
        data: widget.task,
        feedback: Material(
          color: Colors.transparent,
          child: Transform.rotate(
            angle: 0.1,
            child: Transform.scale(
              scale: 1.05,
              child: SizedBox(
                width: AppSizes.columnWidth - (AppSizes.s12 * 2), 
                child: _buildCardContainer(isDragging: true),
              ),
            ),
          ),
        ),
        childWhenDragging: Opacity(
          opacity: 0.3,
          child: _buildCardContainer(),
        ),
        child: _buildCardContainer(),
      ),
    );
  }
  
  Widget _buildCardContainer({bool isDragging = false}) {
    return GestureDetector(
      onTap: () {
        if (!isDragging) {
          showAnimatedDialog(
            context: context,
            child: TaskDetailModal(task: widget.task),
          );
        }
      },
      child: AnimatedScale(
        scale: _isHovering && !isDragging ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          constraints: const BoxConstraints(
            minHeight: AppSizes.cardMinHeight,
          ),
          padding: const EdgeInsets.all(AppSizes.s16),
          decoration: BoxDecoration(
            color: isDragging 
              ? AppColors.surfaceElevated.withValues(alpha: 0.9)
              : AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
            border: Border.all(
              color: _isHovering 
                ? AppColors.primaryCyan.withValues(alpha: 0.5) 
                : Colors.transparent,
              width: _isHovering ? 1.5 : 1,
            ),
            boxShadow: isDragging 
              ? [
                  const BoxShadow(
                    color: Colors.black26,
                    blurRadius: 16,
                    offset: Offset(0, 8),
                  ),
                ]
              : (_isHovering 
                  ? [
                      BoxShadow(
                        color: AppColors.primaryCyan.withValues(alpha: 0.1),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : []),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.task.title,
                style: AppTextStyles.body1.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              const SizedBox(height: AppSizes.s12),
              
              Wrap(
                spacing: AppSizes.s8,
                runSpacing: AppSizes.s8,
                children: widget.task.tags.map((tag) {
                  return TagChip(tag: tag);
                }).toList(),
              ),
              
              const SizedBox(height: AppSizes.s16),
              
              _buildFooter(),
            ],
          ),
        ),
      ),
    ); 
  }
  
  Widget _buildFooter() {
    return Row(
      children: [
        if (widget.task.attachmentCount > 0) ...[
          const Icon(
            LucideIcons.paperclip,
            size: 14,
            color: AppColors.textTertiary,
          ),
          const SizedBox(width: AppSizes.s4),
          Text(
            '${widget.task.attachmentCount}',
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(width: AppSizes.s12),
        ],
        
        if (widget.task.commentCount > 0) ...[
          const Icon(
            LucideIcons.messageSquare,
            size: 14,
            color: AppColors.textTertiary,
          ),
          const SizedBox(width: AppSizes.s4),
          Text(
            '${widget.task.commentCount}',
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
        
        const Spacer(),
        
        UserAvatar(
          initials: widget.task.assignee.initials,
          size: 24,
        ),
      ],
    );
  }
}
