// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TaskEntity _$TaskEntityFromJson(Map<String, dynamic> json) {
  return _TaskEntity.fromJson(json);
}

/// @nodoc
mixin _$TaskEntity {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  TaskStatus get status => throw _privateConstructorUsedError;
  List<TaskTag> get tags => throw _privateConstructorUsedError;
  UserEntity get assignee => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  List<String> get attachments =>
      throw _privateConstructorUsedError; // URLs or paths
  List<String> get comments =>
      throw _privateConstructorUsedError; // Simple strings for now
  DateTime? get dueDate => throw _privateConstructorUsedError;

  /// Serializes this TaskEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskEntityCopyWith<TaskEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskEntityCopyWith<$Res> {
  factory $TaskEntityCopyWith(
    TaskEntity value,
    $Res Function(TaskEntity) then,
  ) = _$TaskEntityCopyWithImpl<$Res, TaskEntity>;
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    TaskStatus status,
    List<TaskTag> tags,
    UserEntity assignee,
    DateTime createdAt,
    List<String> attachments,
    List<String> comments,
    DateTime? dueDate,
  });

  $UserEntityCopyWith<$Res> get assignee;
}

/// @nodoc
class _$TaskEntityCopyWithImpl<$Res, $Val extends TaskEntity>
    implements $TaskEntityCopyWith<$Res> {
  _$TaskEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? status = null,
    Object? tags = null,
    Object? assignee = null,
    Object? createdAt = null,
    Object? attachments = null,
    Object? comments = null,
    Object? dueDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TaskStatus,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<TaskTag>,
            assignee: null == assignee
                ? _value.assignee
                : assignee // ignore: cast_nullable_to_non_nullable
                      as UserEntity,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            attachments: null == attachments
                ? _value.attachments
                : attachments // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            comments: null == comments
                ? _value.comments
                : comments // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }

  /// Create a copy of TaskEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEntityCopyWith<$Res> get assignee {
    return $UserEntityCopyWith<$Res>(_value.assignee, (value) {
      return _then(_value.copyWith(assignee: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TaskEntityImplCopyWith<$Res>
    implements $TaskEntityCopyWith<$Res> {
  factory _$$TaskEntityImplCopyWith(
    _$TaskEntityImpl value,
    $Res Function(_$TaskEntityImpl) then,
  ) = __$$TaskEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    TaskStatus status,
    List<TaskTag> tags,
    UserEntity assignee,
    DateTime createdAt,
    List<String> attachments,
    List<String> comments,
    DateTime? dueDate,
  });

  @override
  $UserEntityCopyWith<$Res> get assignee;
}

/// @nodoc
class __$$TaskEntityImplCopyWithImpl<$Res>
    extends _$TaskEntityCopyWithImpl<$Res, _$TaskEntityImpl>
    implements _$$TaskEntityImplCopyWith<$Res> {
  __$$TaskEntityImplCopyWithImpl(
    _$TaskEntityImpl _value,
    $Res Function(_$TaskEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TaskEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? status = null,
    Object? tags = null,
    Object? assignee = null,
    Object? createdAt = null,
    Object? attachments = null,
    Object? comments = null,
    Object? dueDate = freezed,
  }) {
    return _then(
      _$TaskEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TaskStatus,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<TaskTag>,
        assignee: null == assignee
            ? _value.assignee
            : assignee // ignore: cast_nullable_to_non_nullable
                  as UserEntity,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        attachments: null == attachments
            ? _value._attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        comments: null == comments
            ? _value._comments
            : comments // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskEntityImpl extends _TaskEntity {
  const _$TaskEntityImpl({
    required this.id,
    required this.title,
    this.description = '',
    required this.status,
    final List<TaskTag> tags = const [],
    required this.assignee,
    required this.createdAt,
    final List<String> attachments = const [],
    final List<String> comments = const [],
    this.dueDate,
  }) : _tags = tags,
       _attachments = attachments,
       _comments = comments,
       super._();

  factory _$TaskEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskEntityImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  @JsonKey()
  final String description;
  @override
  final TaskStatus status;
  final List<TaskTag> _tags;
  @override
  @JsonKey()
  List<TaskTag> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final UserEntity assignee;
  @override
  final DateTime createdAt;
  final List<String> _attachments;
  @override
  @JsonKey()
  List<String> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  // URLs or paths
  final List<String> _comments;
  // URLs or paths
  @override
  @JsonKey()
  List<String> get comments {
    if (_comments is EqualUnmodifiableListView) return _comments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_comments);
  }

  // Simple strings for now
  @override
  final DateTime? dueDate;

  @override
  String toString() {
    return 'TaskEntity(id: $id, title: $title, description: $description, status: $status, tags: $tags, assignee: $assignee, createdAt: $createdAt, attachments: $attachments, comments: $comments, dueDate: $dueDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.assignee, assignee) ||
                other.assignee == assignee) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(
              other._attachments,
              _attachments,
            ) &&
            const DeepCollectionEquality().equals(other._comments, _comments) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    status,
    const DeepCollectionEquality().hash(_tags),
    assignee,
    createdAt,
    const DeepCollectionEquality().hash(_attachments),
    const DeepCollectionEquality().hash(_comments),
    dueDate,
  );

  /// Create a copy of TaskEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskEntityImplCopyWith<_$TaskEntityImpl> get copyWith =>
      __$$TaskEntityImplCopyWithImpl<_$TaskEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskEntityImplToJson(this);
  }
}

abstract class _TaskEntity extends TaskEntity {
  const factory _TaskEntity({
    required final String id,
    required final String title,
    final String description,
    required final TaskStatus status,
    final List<TaskTag> tags,
    required final UserEntity assignee,
    required final DateTime createdAt,
    final List<String> attachments,
    final List<String> comments,
    final DateTime? dueDate,
  }) = _$TaskEntityImpl;
  const _TaskEntity._() : super._();

  factory _TaskEntity.fromJson(Map<String, dynamic> json) =
      _$TaskEntityImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  TaskStatus get status;
  @override
  List<TaskTag> get tags;
  @override
  UserEntity get assignee;
  @override
  DateTime get createdAt;
  @override
  List<String> get attachments; // URLs or paths
  @override
  List<String> get comments; // Simple strings for now
  @override
  DateTime? get dueDate;

  /// Create a copy of TaskEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskEntityImplCopyWith<_$TaskEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TaskTag _$TaskTagFromJson(Map<String, dynamic> json) {
  return _TaskTag.fromJson(json);
}

/// @nodoc
mixin _$TaskTag {
  String get label => throw _privateConstructorUsedError;
  @ColorConverter()
  Color get color => throw _privateConstructorUsedError;

  /// Serializes this TaskTag to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskTag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskTagCopyWith<TaskTag> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskTagCopyWith<$Res> {
  factory $TaskTagCopyWith(TaskTag value, $Res Function(TaskTag) then) =
      _$TaskTagCopyWithImpl<$Res, TaskTag>;
  @useResult
  $Res call({String label, @ColorConverter() Color color});
}

/// @nodoc
class _$TaskTagCopyWithImpl<$Res, $Val extends TaskTag>
    implements $TaskTagCopyWith<$Res> {
  _$TaskTagCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskTag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? color = null}) {
    return _then(
      _value.copyWith(
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as Color,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TaskTagImplCopyWith<$Res> implements $TaskTagCopyWith<$Res> {
  factory _$$TaskTagImplCopyWith(
    _$TaskTagImpl value,
    $Res Function(_$TaskTagImpl) then,
  ) = __$$TaskTagImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, @ColorConverter() Color color});
}

/// @nodoc
class __$$TaskTagImplCopyWithImpl<$Res>
    extends _$TaskTagCopyWithImpl<$Res, _$TaskTagImpl>
    implements _$$TaskTagImplCopyWith<$Res> {
  __$$TaskTagImplCopyWithImpl(
    _$TaskTagImpl _value,
    $Res Function(_$TaskTagImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TaskTag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? color = null}) {
    return _then(
      _$TaskTagImpl(
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as Color,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskTagImpl extends _TaskTag {
  const _$TaskTagImpl({
    required this.label,
    @ColorConverter() required this.color,
  }) : super._();

  factory _$TaskTagImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskTagImplFromJson(json);

  @override
  final String label;
  @override
  @ColorConverter()
  final Color color;

  @override
  String toString() {
    return 'TaskTag(label: $label, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskTagImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, color);

  /// Create a copy of TaskTag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskTagImplCopyWith<_$TaskTagImpl> get copyWith =>
      __$$TaskTagImplCopyWithImpl<_$TaskTagImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskTagImplToJson(this);
  }
}

abstract class _TaskTag extends TaskTag {
  const factory _TaskTag({
    required final String label,
    @ColorConverter() required final Color color,
  }) = _$TaskTagImpl;
  const _TaskTag._() : super._();

  factory _TaskTag.fromJson(Map<String, dynamic> json) = _$TaskTagImpl.fromJson;

  @override
  String get label;
  @override
  @ColorConverter()
  Color get color;

  /// Create a copy of TaskTag
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskTagImplCopyWith<_$TaskTagImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
