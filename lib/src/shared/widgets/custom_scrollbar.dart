import 'package:flutter/material.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';

class CustomScrollbar extends StatelessWidget {
  final Widget child;
  final ScrollController? controller;
  final Axis axis;
  
  const CustomScrollbar({
    required this.child,
    this.axis = Axis.vertical,
    this.controller,
    super.key,
  });
  
  @override
  Widget build(BuildContext context) {
    return RawScrollbar(
      controller: controller,
      thumbVisibility: true,
      thickness: 8,
      radius: const Radius.circular(4),
      thumbColor: AppColors.surfaceElevated.withValues(alpha: 0.6),
      trackColor: AppColors.background.withValues(alpha: 0.3),
      trackVisibility: true,
      trackBorderColor: Colors.transparent,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          scrollbars: false,
        ),
        child: child,
      ),
    );
  }
}
