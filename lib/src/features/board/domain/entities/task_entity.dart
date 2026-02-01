import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';
import 'package:taskflow/src/shared/models/user_model.dart';
import 'package:uuid/uuid.dart';

part 'task_entity.freezed.dart';
part 'task_entity.g.dart';

class ColorConverter implements JsonConverter<Color, int> {
  const ColorConverter();

  @override
  Color fromJson(int json) => Color(json);

  @override
  int toJson(Color object) => object.toARGB32();
}

@freezed
class TaskEntity with _$TaskEntity {
  const factory TaskEntity({
    required String id,
    required String title,
    @Default('') String description,
    required TaskStatus status,
    @Default([]) List<TaskTag> tags,
    required UserEntity assignee,
    required DateTime createdAt,
    @Default([]) List<String> attachments, 
    @Default([]) List<String> comments, 
    DateTime? dueDate,
  }) = _TaskEntity;

  const TaskEntity._(); 

  int get attachmentCount => attachments.length;
  int get commentCount => comments.length;

  factory TaskEntity.fromJson(Map<String, dynamic> json) =>
      _$TaskEntityFromJson(json);
  
  static TaskEntity create({
    required String title,
    required String description,
    required TaskType type,
    required UserEntity assignee,
    List<String> attachments = const [],
    List<String> comments = const [],
  }) {
    return TaskEntity(
      id: const Uuid().v4(),
      title: title,
      description: description,
      status: TaskStatus.backlog,
      tags: [TaskTag.fromType(type)],
      assignee: assignee,
      createdAt: DateTime.now(),
      attachments: attachments,
      comments: comments,
    );
  }
}

@freezed
class TaskTag with _$TaskTag {
  const TaskTag._();

  const factory TaskTag({
    required String label,
    @ColorConverter() required Color color,
  }) = _TaskTag;
  
  factory TaskTag.fromJson(Map<String, dynamic> json) =>
      _$TaskTagFromJson(json);
  
  static TaskTag get backend => const TaskTag(
    label: 'Backend',
    color: AppColors.tagBackend,
  );
  
  static TaskTag get frontend => const TaskTag(
    label: 'Frontend',
    color: AppColors.tagFrontend,
  );
  
  static TaskTag get bug => const TaskTag(
    label: 'Bug',
    color: AppColors.tagBug,
  );
  
  static TaskTag get feature => const TaskTag(
    label: 'Feature',
    color: AppColors.tagFeature,
  );
  
  static TaskTag get testing => const TaskTag(
    label: 'Testing',
    color: AppColors.tagTesting,
  );

  static TaskTag get docs => const TaskTag(
    label: 'Documentación',
    color: AppColors.tagDocs,
  );
  
  static TaskTag get design => const TaskTag(
    label: 'Diseño',
    color: AppColors.tagDesign,
  );

  static TaskTag fromType(TaskType type) {
    switch (type) {
      case TaskType.backend:
        return backend;
      case TaskType.frontend:
        return frontend;
      case TaskType.bug:
        return bug;
      case TaskType.feature:
        return feature;
      case TaskType.design:
        return design;
      case TaskType.devops:
        return const TaskTag(label: 'DevOps', color: AppColors.tagDevOps);
      case TaskType.testing:
        return testing;
      case TaskType.docs:
        return docs;
    }
  }
}

enum TaskStatus {
  backlog('backlog'),
  todo('todo'),
  inProgress('in_progress'),
  inReview('in_review'),
  completed('completed');
  
  const TaskStatus(this.id);
  final String id;
}

enum TaskType {
  backend('Backend'),
  frontend('Frontend'),
  bug('Bug'),
  feature('Feature'),
  design('Diseño'),
  devops('DevOps'),
  testing('Testing'),
  docs('Documentación');
  
  const TaskType(this.label);
  final String label;
}
