import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';
import 'package:taskflow/src/features/board/domain/entities/column_entity.dart';

abstract class TaskRepository {
  Future<List<ColumnEntity>> getColumns();
  Future<void> createTask(TaskEntity task);
  Future<void> moveTask(String taskId, TaskStatus newStatus);
  Future<void> deleteTask(String taskId);
  Future<void> updateTask(TaskEntity task);
}
