import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';
import 'package:taskflow/src/features/board/domain/entities/column_entity.dart';
import 'package:taskflow/src/features/board/domain/repositories/task_repository.dart';
import 'package:taskflow/src/shared/data/mock_data_source.dart';

class TaskRepositoryImpl implements TaskRepository {
  @override
  Future<List<ColumnEntity>> getColumns() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockDataSource.getColumns();
  }
  
  @override
  Future<void> createTask(TaskEntity task) async {
    await Future.delayed(const Duration(milliseconds: 200));
    MockDataSource.addTask(task);
  }
  
  @override
  Future<void> moveTask(String taskId, TaskStatus newStatus) async {
    await Future.delayed(const Duration(milliseconds: 150));
    MockDataSource.moveTask(taskId, newStatus);
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    MockDataSource.deleteTask(taskId);
  }

  @override
  Future<void> updateTask(TaskEntity task) async {
     await Future.delayed(const Duration(milliseconds: 200));
     MockDataSource.updateTask(task);
  }
}
