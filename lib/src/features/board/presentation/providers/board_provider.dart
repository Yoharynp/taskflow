import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:taskflow/src/features/board/domain/entities/column_entity.dart';
import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';
import 'package:taskflow/src/features/board/data/repositories/task_repository_impl.dart';

part 'board_provider.g.dart';

@riverpod
class Board extends _$Board {
  late final TaskRepositoryImpl _repository;
  
  @override
  Future<List<ColumnEntity>> build() async {
    _repository = TaskRepositoryImpl();
    return _repository.getColumns();
  }
  
  Future<void> createTask(TaskEntity task) async {
    final previousState = state;
    
    // 1. Optimistic Update
    state = state.whenData((columns) {
      return columns.map((col) {
        if (col.status == task.status) {
          // Add to start or end? Usually end of backlog.
          return col.copyWith(tasks: [...col.tasks, task]);
        }
        return col;
      }).toList();
    });

    // 2. Network Call
    try {
      await _repository.createTask(task);
    } catch (e) {
      state = previousState;
    }
  }
  
  Future<void> moveTask(String taskId, TaskStatus newStatus) async {
    final previousState = state;
    
    // 1. Optimistic Update
    state = state.whenData((columns) {
      return columns.map((col) {
        // Remove task if it was in this column but not the new status (unless logic is simplified)
        // Actually, simple logic: remove from old column, add to new column.
        
        // Find if task is in this column
        final taskIndex = col.tasks.indexWhere((t) => t.id == taskId);
        
        if (col.status == newStatus) {
           // Target column: Check if task already here (shouldn't be, but robust check)
           if (taskIndex == -1) {
             // We need the task object. In a real app we might need to find it from previous state first.
             // But map runs on all columns. We can search in all columns first or do a two-pass.
             // For simplicity/performance in this optimistic update let's assume we find it.
             // Wait, map is declarative.
             // We need the task entity to move it.
             TaskEntity? taskToMove;
             for (final c in columns) {
               final t = c.tasks.where((t) => t.id == taskId).firstOrNull;
               if (t != null) {
                 taskToMove = t.copyWith(status: newStatus); 
                 break;
               }
             }
             
             if (taskToMove != null) {
               return col.copyWith(tasks: [...col.tasks, taskToMove]);
             }
           }
           return col;
        } else {
          // Source (or unrelated) column: Remove task if present
          if (taskIndex != -1) {
             return col.copyWith(
               tasks: col.tasks.where((t) => t.id != taskId).toList(),
             );
          }
          return col;
        }
      }).toList();
    });

    try {
      await _repository.moveTask(taskId, newStatus);
    } catch (e) {
      state = previousState;
    }
  }
  Future<void> deleteTask(String taskId) async {
    final previousState = state;
    
    state = state.whenData((columns) {
      return columns.map((col) {
        return col.copyWith(tasks: col.tasks.where((t) => t.id != taskId).toList());
      }).toList();
    });

    try {
      await _repository.deleteTask(taskId); 
    } catch (e) {
      state = previousState;
    }
  }

  Future<void> updateTask(TaskEntity updatedTask) async {
    final previousState = state;
    
    state = state.whenData((columns) {
      return columns.map((col) {
        if (col.status == updatedTask.status) {
           final tasks = col.tasks.map((t) => t.id == updatedTask.id ? updatedTask : t).toList();
           return col.copyWith(tasks: tasks);
        }
        return col;
      }).toList();
    });

    try {
      await _repository.updateTask(updatedTask);
    } catch (e) {
      state = previousState;
    }
  }
}

// Search State
final searchProvider = StateProvider<String>((ref) => '');

// Filtered Board Provider
final filteredBoardProvider = Provider<AsyncValue<List<ColumnEntity>>>((ref) {
  final boardAsync = ref.watch(boardProvider);
  final query = ref.watch(searchProvider).toLowerCase();
  
  return boardAsync.whenData((columns) {
    if (query.isEmpty) return columns;
    
    return columns.map((col) {
      final filteredTasks = col.tasks.where((task) {
        final matchTitle = task.title.toLowerCase().contains(query);
        final matchTag = task.tags.any((tag) => tag.label.toLowerCase().contains(query));
        return matchTitle || matchTag;
      }).toList();
      
      return col.copyWith(tasks: filteredTasks);
    }).toList();
  });
});
