// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskEntityImpl _$$TaskEntityImplFromJson(Map<String, dynamic> json) =>
    _$TaskEntityImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      status: $enumDecode(_$TaskStatusEnumMap, json['status']),
      tags:
          (json['tags'] as List<dynamic>?)
              ?.map((e) => TaskTag.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      assignee: UserEntity.fromJson(json['assignee'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
      attachments:
          (json['attachments'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      comments:
          (json['comments'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
    );

Map<String, dynamic> _$$TaskEntityImplToJson(_$TaskEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'status': _$TaskStatusEnumMap[instance.status]!,
      'tags': instance.tags,
      'assignee': instance.assignee,
      'createdAt': instance.createdAt.toIso8601String(),
      'attachments': instance.attachments,
      'comments': instance.comments,
      'dueDate': instance.dueDate?.toIso8601String(),
    };

const _$TaskStatusEnumMap = {
  TaskStatus.backlog: 'backlog',
  TaskStatus.todo: 'todo',
  TaskStatus.inProgress: 'inProgress',
  TaskStatus.inReview: 'inReview',
  TaskStatus.completed: 'completed',
};

_$TaskTagImpl _$$TaskTagImplFromJson(Map<String, dynamic> json) =>
    _$TaskTagImpl(
      label: json['label'] as String,
      color: const ColorConverter().fromJson((json['color'] as num).toInt()),
    );

Map<String, dynamic> _$$TaskTagImplToJson(_$TaskTagImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'color': const ColorConverter().toJson(instance.color),
    };
