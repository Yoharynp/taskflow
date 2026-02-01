import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';
import 'package:taskflow/src/core/constants/app_sizes.dart';
import 'package:taskflow/src/core/constants/app_text_styles.dart';
import 'package:taskflow/src/shared/widgets/search_bar_widget.dart';
import 'package:taskflow/src/shared/widgets/user_avatar.dart';
import 'package:taskflow/src/features/task_detail/presentation/widgets/task_creation_modal.dart';
import 'package:taskflow/src/shared/utils/dialog_utils.dart'; // Import utility

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.headerHeight,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.s24),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(
            color: AppColors.surfaceElevated,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          _LogoSection(),
          
          const SizedBox(width: AppSizes.s32),
          
          const Expanded(
            child: SearchBarWidget(),
          ),
          
          const SizedBox(width: AppSizes.s24),
          
          const _NewTaskButton(),
          
          const SizedBox(width: AppSizes.s16),
          
          const UserAvatar(
            initials: 'JD',
            size: AppSizes.avatarSize,
          ),
        ],
      ),
    );
  }
}

class _LogoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [AppColors.gradientStart, AppColors.gradientEnd],
      ).createShader(bounds),
      child: Text(
        'TaskFlow',
        style: AppTextStyles.h5.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _NewTaskButton extends StatelessWidget {
  const _NewTaskButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.gradientStart, AppColors.gradientEnd],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      child: ElevatedButton.icon(
        onPressed: () {
          showAnimatedDialog(
            context: context,
            child: const TaskCreationModal(),
          );
        },
        icon: const Icon(LucideIcons.plus, size: 18, color: Colors.white),
        label: const Text(
          'Nueva Tarea', 
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.s20,
            vertical: AppSizes.s12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
          ),
        ),
      ),
    );
  }
}
