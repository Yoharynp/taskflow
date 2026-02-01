import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';
import 'package:taskflow/src/core/constants/app_sizes.dart';
import 'package:taskflow/src/features/board/domain/entities/column_entity.dart';
import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';
import 'package:taskflow/src/features/board/presentation/providers/board_provider.dart';
import 'package:taskflow/src/features/board/presentation/widgets/column_header.dart';
import 'package:taskflow/src/features/board/presentation/widgets/task_card.dart';

class BoardColumn extends ConsumerWidget {
  final ColumnEntity column;
  
  const BoardColumn({required this.column, super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      
      decoration: BoxDecoration(
        color: Colors.transparent, 
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          
          ColumnHeader(
            title: column.title,
            taskCount: column.tasks.length,
            status: column.status,
          ),
          
          
          Expanded(
            child: DragTarget<TaskEntity>(
              onWillAcceptWithDetails: (details) => details.data.status != column.status, 
              onAcceptWithDetails: (details) {
                
                ref.read(boardProvider.notifier).moveTask(details.data.id, column.status);
              },
              builder: (context, candidateData, rejectedData) {
                final isHovering = candidateData.isNotEmpty;
                
                return Container(
                  decoration: BoxDecoration(
                    color: isHovering 
                      ? AppColors.dragFeedback 
                      : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppSizes.radiusM),
                  ),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppSizes.s12),
                    itemCount: column.tasks.length,
                    separatorBuilder: (_, __) => const SizedBox(height: AppSizes.s12),
                    itemBuilder: (context, index) {
                      final task = column.tasks[index];
                      return TaskCard(
                        key: ValueKey(task.id),
                        task: task,
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
