// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'column_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ColumnEntityImpl _$$ColumnEntityImplFromJson(Map<String, dynamic> json) =>
    _$ColumnEntityImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      order: (json['order'] as num).toInt(),
      status: $enumDecode(_$TaskStatusEnumMap, json['status']),
      tasks:
          (json['tasks'] as List<dynamic>?)
              ?.map((e) => TaskEntity.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ColumnEntityImplToJson(_$ColumnEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'order': instance.order,
      'status': _$TaskStatusEnumMap[instance.status]!,
      'tasks': instance.tasks,
    };

const _$TaskStatusEnumMap = {
  TaskStatus.backlog: 'backlog',
  TaskStatus.todo: 'todo',
  TaskStatus.inProgress: 'inProgress',
  TaskStatus.inReview: 'inReview',
  TaskStatus.completed: 'completed',
};
