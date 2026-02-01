import 'package:freezed_annotation/freezed_annotation.dart';
import 'task_entity.dart';

part 'column_entity.freezed.dart';
part 'column_entity.g.dart';

@freezed
class ColumnEntity with _$ColumnEntity {
  const factory ColumnEntity({
    required String id,
    required String title,
    required int order,
    required TaskStatus status,
    @Default([]) List<TaskEntity> tasks,
  }) = _ColumnEntity;

  factory ColumnEntity.fromJson(Map<String, dynamic> json) =>
      _$ColumnEntityFromJson(json);
}
