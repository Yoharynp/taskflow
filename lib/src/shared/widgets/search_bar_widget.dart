import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';
import 'package:taskflow/src/core/constants/app_sizes.dart';
import 'package:taskflow/src/core/constants/app_text_styles.dart';
import 'package:taskflow/src/features/board/presentation/providers/board_provider.dart';

class SearchBarWidget extends ConsumerWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 400),
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        border: Border.all(
          color: AppColors.surfaceElevated,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.s12),
            child: Icon(
              LucideIcons.search,
              size: 18,
              color: AppColors.textTertiary,
            ),
          ),
          Expanded(
            child: TextField(
              onChanged: (value) {
                ref.read(searchProvider.notifier).state = value;
              },
              style: AppTextStyles.body2.copyWith(
                color: AppColors.textPrimary, // Fixed text color
              ),
              cursorColor: AppColors.primaryCyan,
              decoration: const InputDecoration(
                hintText: 'Buscar tareas...',
                hintStyle: TextStyle(color: AppColors.textTertiary),
                border: InputBorder.none,
                contentPadding: EdgeInsets.only(bottom: 8)
              ),
            ),
          ),
        ],
      ),
    );
  }
}
