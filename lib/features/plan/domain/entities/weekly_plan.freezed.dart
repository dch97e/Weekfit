// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weekly_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$WeeklyPlan {
  String get id => throw _privateConstructorUsedError;
  int get semanaNumero => throw _privateConstructorUsedError;
  DateTime get fechaInicio => throw _privateConstructorUsedError;
  DateTime get fechaFin => throw _privateConstructorUsedError;
  List<Session> get sessions => throw _privateConstructorUsedError;

  /// Create a copy of WeeklyPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeeklyPlanCopyWith<WeeklyPlan> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeeklyPlanCopyWith<$Res> {
  factory $WeeklyPlanCopyWith(
    WeeklyPlan value,
    $Res Function(WeeklyPlan) then,
  ) = _$WeeklyPlanCopyWithImpl<$Res, WeeklyPlan>;
  @useResult
  $Res call({
    String id,
    int semanaNumero,
    DateTime fechaInicio,
    DateTime fechaFin,
    List<Session> sessions,
  });
}

/// @nodoc
class _$WeeklyPlanCopyWithImpl<$Res, $Val extends WeeklyPlan>
    implements $WeeklyPlanCopyWith<$Res> {
  _$WeeklyPlanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeeklyPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? semanaNumero = null,
    Object? fechaInicio = null,
    Object? fechaFin = null,
    Object? sessions = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            semanaNumero: null == semanaNumero
                ? _value.semanaNumero
                : semanaNumero // ignore: cast_nullable_to_non_nullable
                      as int,
            fechaInicio: null == fechaInicio
                ? _value.fechaInicio
                : fechaInicio // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            fechaFin: null == fechaFin
                ? _value.fechaFin
                : fechaFin // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            sessions: null == sessions
                ? _value.sessions
                : sessions // ignore: cast_nullable_to_non_nullable
                      as List<Session>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WeeklyPlanImplCopyWith<$Res>
    implements $WeeklyPlanCopyWith<$Res> {
  factory _$$WeeklyPlanImplCopyWith(
    _$WeeklyPlanImpl value,
    $Res Function(_$WeeklyPlanImpl) then,
  ) = __$$WeeklyPlanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    int semanaNumero,
    DateTime fechaInicio,
    DateTime fechaFin,
    List<Session> sessions,
  });
}

/// @nodoc
class __$$WeeklyPlanImplCopyWithImpl<$Res>
    extends _$WeeklyPlanCopyWithImpl<$Res, _$WeeklyPlanImpl>
    implements _$$WeeklyPlanImplCopyWith<$Res> {
  __$$WeeklyPlanImplCopyWithImpl(
    _$WeeklyPlanImpl _value,
    $Res Function(_$WeeklyPlanImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WeeklyPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? semanaNumero = null,
    Object? fechaInicio = null,
    Object? fechaFin = null,
    Object? sessions = null,
  }) {
    return _then(
      _$WeeklyPlanImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        semanaNumero: null == semanaNumero
            ? _value.semanaNumero
            : semanaNumero // ignore: cast_nullable_to_non_nullable
                  as int,
        fechaInicio: null == fechaInicio
            ? _value.fechaInicio
            : fechaInicio // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        fechaFin: null == fechaFin
            ? _value.fechaFin
            : fechaFin // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        sessions: null == sessions
            ? _value._sessions
            : sessions // ignore: cast_nullable_to_non_nullable
                  as List<Session>,
      ),
    );
  }
}

/// @nodoc

class _$WeeklyPlanImpl extends _WeeklyPlan {
  const _$WeeklyPlanImpl({
    required this.id,
    required this.semanaNumero,
    required this.fechaInicio,
    required this.fechaFin,
    final List<Session> sessions = const <Session>[],
  }) : _sessions = sessions,
       super._();

  @override
  final String id;
  @override
  final int semanaNumero;
  @override
  final DateTime fechaInicio;
  @override
  final DateTime fechaFin;
  final List<Session> _sessions;
  @override
  @JsonKey()
  List<Session> get sessions {
    if (_sessions is EqualUnmodifiableListView) return _sessions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sessions);
  }

  @override
  String toString() {
    return 'WeeklyPlan(id: $id, semanaNumero: $semanaNumero, fechaInicio: $fechaInicio, fechaFin: $fechaFin, sessions: $sessions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeeklyPlanImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.semanaNumero, semanaNumero) ||
                other.semanaNumero == semanaNumero) &&
            (identical(other.fechaInicio, fechaInicio) ||
                other.fechaInicio == fechaInicio) &&
            (identical(other.fechaFin, fechaFin) ||
                other.fechaFin == fechaFin) &&
            const DeepCollectionEquality().equals(other._sessions, _sessions));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    semanaNumero,
    fechaInicio,
    fechaFin,
    const DeepCollectionEquality().hash(_sessions),
  );

  /// Create a copy of WeeklyPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeeklyPlanImplCopyWith<_$WeeklyPlanImpl> get copyWith =>
      __$$WeeklyPlanImplCopyWithImpl<_$WeeklyPlanImpl>(this, _$identity);
}

abstract class _WeeklyPlan extends WeeklyPlan {
  const factory _WeeklyPlan({
    required final String id,
    required final int semanaNumero,
    required final DateTime fechaInicio,
    required final DateTime fechaFin,
    final List<Session> sessions,
  }) = _$WeeklyPlanImpl;
  const _WeeklyPlan._() : super._();

  @override
  String get id;
  @override
  int get semanaNumero;
  @override
  DateTime get fechaInicio;
  @override
  DateTime get fechaFin;
  @override
  List<Session> get sessions;

  /// Create a copy of WeeklyPlan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeeklyPlanImplCopyWith<_$WeeklyPlanImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
