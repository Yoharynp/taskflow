// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'column_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ColumnEntity _$ColumnEntityFromJson(Map<String, dynamic> json) {
  return _ColumnEntity.fromJson(json);
}

/// @nodoc
mixin _$ColumnEntity {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  TaskStatus get status => throw _privateConstructorUsedError;
  List<TaskEntity> get tasks => throw _privateConstructorUsedError;

  /// Serializes this ColumnEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ColumnEntityCopyWith<ColumnEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ColumnEntityCopyWith<$Res> {
  factory $ColumnEntityCopyWith(
    ColumnEntity value,
    $Res Function(ColumnEntity) then,
  ) = _$ColumnEntityCopyWithImpl<$Res, ColumnEntity>;
  @useResult
  $Res call({
    String id,
    String title,
    int order,
    TaskStatus status,
    List<TaskEntity> tasks,
  });
}

/// @nodoc
class _$ColumnEntityCopyWithImpl<$Res, $Val extends ColumnEntity>
    implements $ColumnEntityCopyWith<$Res> {
  _$ColumnEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? order = null,
    Object? status = null,
    Object? tasks = null,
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
            order: null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TaskStatus,
            tasks: null == tasks
                ? _value.tasks
                : tasks // ignore: cast_nullable_to_non_nullable
                      as List<TaskEntity>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ColumnEntityImplCopyWith<$Res>
    implements $ColumnEntityCopyWith<$Res> {
  factory _$$ColumnEntityImplCopyWith(
    _$ColumnEntityImpl value,
    $Res Function(_$ColumnEntityImpl) then,
  ) = __$$ColumnEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    int order,
    TaskStatus status,
    List<TaskEntity> tasks,
  });
}

/// @nodoc
class __$$ColumnEntityImplCopyWithImpl<$Res>
    extends _$ColumnEntityCopyWithImpl<$Res, _$ColumnEntityImpl>
    implements _$$ColumnEntityImplCopyWith<$Res> {
  __$$ColumnEntityImplCopyWithImpl(
    _$ColumnEntityImpl _value,
    $Res Function(_$ColumnEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? order = null,
    Object? status = null,
    Object? tasks = null,
  }) {
    return _then(
      _$ColumnEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        order: null == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TaskStatus,
        tasks: null == tasks
            ? _value._tasks
            : tasks // ignore: cast_nullable_to_non_nullable
                  as List<TaskEntity>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ColumnEntityImpl implements _ColumnEntity {
  const _$ColumnEntityImpl({
    required this.id,
    required this.title,
    required this.order,
    required this.status,
    final List<TaskEntity> tasks = const [],
  }) : _tasks = tasks;

  factory _$ColumnEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$ColumnEntityImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final int order;
  @override
  final TaskStatus status;
  final List<TaskEntity> _tasks;
  @override
  @JsonKey()
  List<TaskEntity> get tasks {
    if (_tasks is EqualUnmodifiableListView) return _tasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tasks);
  }

  @override
  String toString() {
    return 'ColumnEntity(id: $id, title: $title, order: $order, status: $status, tasks: $tasks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ColumnEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._tasks, _tasks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    order,
    status,
    const DeepCollectionEquality().hash(_tasks),
  );

  /// Create a copy of ColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ColumnEntityImplCopyWith<_$ColumnEntityImpl> get copyWith =>
      __$$ColumnEntityImplCopyWithImpl<_$ColumnEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ColumnEntityImplToJson(this);
  }
}

abstract class _ColumnEntity implements ColumnEntity {
  const factory _ColumnEntity({
    required final String id,
    required final String title,
    required final int order,
    required final TaskStatus status,
    final List<TaskEntity> tasks,
  }) = _$ColumnEntityImpl;

  factory _ColumnEntity.fromJson(Map<String, dynamic> json) =
      _$ColumnEntityImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  int get order;
  @override
  TaskStatus get status;
  @override
  List<TaskEntity> get tasks;

  /// Create a copy of ColumnEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ColumnEntityImplCopyWith<_$ColumnEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
