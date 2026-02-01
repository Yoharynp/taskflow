import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/src/shared/widgets/app_header.dart';
import 'package:taskflow/src/features/board/presentation/widgets/kanban_board.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';

class BoardScreen extends ConsumerWidget {
  const BoardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
           AppHeader(),
          
          // Board Area
          Expanded(
             child: KanbanBoard(),
          ),
        ],
      ),
    );
  }
}
