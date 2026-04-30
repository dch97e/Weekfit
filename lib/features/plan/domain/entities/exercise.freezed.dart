// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Exercise {
  String get id => throw _privateConstructorUsedError;
  String get sessionId => throw _privateConstructorUsedError;
  String get nombre => throw _privateConstructorUsedError;
  String get descripcion => throw _privateConstructorUsedError;
  int get series => throw _privateConstructorUsedError;
  int get repeticiones => throw _privateConstructorUsedError;
  int get descansoSegundos => throw _privateConstructorUsedError;
  int get orden => throw _privateConstructorUsedError;
  bool get completado => throw _privateConstructorUsedError;

  /// Create a copy of Exercise
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExerciseCopyWith<Exercise> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseCopyWith<$Res> {
  factory $ExerciseCopyWith(Exercise value, $Res Function(Exercise) then) =
      _$ExerciseCopyWithImpl<$Res, Exercise>;
  @useResult
  $Res call({
    String id,
    String sessionId,
    String nombre,
    String descripcion,
    int series,
    int repeticiones,
    int descansoSegundos,
    int orden,
    bool completado,
  });
}

/// @nodoc
class _$ExerciseCopyWithImpl<$Res, $Val extends Exercise>
    implements $ExerciseCopyWith<$Res> {
  _$ExerciseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Exercise
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sessionId = null,
    Object? nombre = null,
    Object? descripcion = null,
    Object? series = null,
    Object? repeticiones = null,
    Object? descansoSegundos = null,
    Object? orden = null,
    Object? completado = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as String,
            nombre: null == nombre
                ? _value.nombre
                : nombre // ignore: cast_nullable_to_non_nullable
                      as String,
            descripcion: null == descripcion
                ? _value.descripcion
                : descripcion // ignore: cast_nullable_to_non_nullable
                      as String,
            series: null == series
                ? _value.series
                : series // ignore: cast_nullable_to_non_nullable
                      as int,
            repeticiones: null == repeticiones
                ? _value.repeticiones
                : repeticiones // ignore: cast_nullable_to_non_nullable
                      as int,
            descansoSegundos: null == descansoSegundos
                ? _value.descansoSegundos
                : descansoSegundos // ignore: cast_nullable_to_non_nullable
                      as int,
            orden: null == orden
                ? _value.orden
                : orden // ignore: cast_nullable_to_non_nullable
                      as int,
            completado: null == completado
                ? _value.completado
                : completado // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExerciseImplCopyWith<$Res>
    implements $ExerciseCopyWith<$Res> {
  factory _$$ExerciseImplCopyWith(
    _$ExerciseImpl value,
    $Res Function(_$ExerciseImpl) then,
  ) = __$$ExerciseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String sessionId,
    String nombre,
    String descripcion,
    int series,
    int repeticiones,
    int descansoSegundos,
    int orden,
    bool completado,
  });
}

/// @nodoc
class __$$ExerciseImplCopyWithImpl<$Res>
    extends _$ExerciseCopyWithImpl<$Res, _$ExerciseImpl>
    implements _$$ExerciseImplCopyWith<$Res> {
  __$$ExerciseImplCopyWithImpl(
    _$ExerciseImpl _value,
    $Res Function(_$ExerciseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Exercise
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sessionId = null,
    Object? nombre = null,
    Object? descripcion = null,
    Object? series = null,
    Object? repeticiones = null,
    Object? descansoSegundos = null,
    Object? orden = null,
    Object? completado = null,
  }) {
    return _then(
      _$ExerciseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String,
        nombre: null == nombre
            ? _value.nombre
            : nombre // ignore: cast_nullable_to_non_nullable
                  as String,
        descripcion: null == descripcion
            ? _value.descripcion
            : descripcion // ignore: cast_nullable_to_non_nullable
                  as String,
        series: null == series
            ? _value.series
            : series // ignore: cast_nullable_to_non_nullable
                  as int,
        repeticiones: null == repeticiones
            ? _value.repeticiones
            : repeticiones // ignore: cast_nullable_to_non_nullable
                  as int,
        descansoSegundos: null == descansoSegundos
            ? _value.descansoSegundos
            : descansoSegundos // ignore: cast_nullable_to_non_nullable
                  as int,
        orden: null == orden
            ? _value.orden
            : orden // ignore: cast_nullable_to_non_nullable
                  as int,
        completado: null == completado
            ? _value.completado
            : completado // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$ExerciseImpl implements _Exercise {
  const _$ExerciseImpl({
    required this.id,
    required this.sessionId,
    required this.nombre,
    required this.descripcion,
    required this.series,
    required this.repeticiones,
    required this.descansoSegundos,
    required this.orden,
    this.completado = false,
  });

  @override
  final String id;
  @override
  final String sessionId;
  @override
  final String nombre;
  @override
  final String descripcion;
  @override
  final int series;
  @override
  final int repeticiones;
  @override
  final int descansoSegundos;
  @override
  final int orden;
  @override
  @JsonKey()
  final bool completado;

  @override
  String toString() {
    return 'Exercise(id: $id, sessionId: $sessionId, nombre: $nombre, descripcion: $descripcion, series: $series, repeticiones: $repeticiones, descansoSegundos: $descansoSegundos, orden: $orden, completado: $completado)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.nombre, nombre) || other.nombre == nombre) &&
            (identical(other.descripcion, descripcion) ||
                other.descripcion == descripcion) &&
            (identical(other.series, series) || other.series == series) &&
            (identical(other.repeticiones, repeticiones) ||
                other.repeticiones == repeticiones) &&
            (identical(other.descansoSegundos, descansoSegundos) ||
                other.descansoSegundos == descansoSegundos) &&
            (identical(other.orden, orden) || other.orden == orden) &&
            (identical(other.completado, completado) ||
                other.completado == completado));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    sessionId,
    nombre,
    descripcion,
    series,
    repeticiones,
    descansoSegundos,
    orden,
    completado,
  );

  /// Create a copy of Exercise
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseImplCopyWith<_$ExerciseImpl> get copyWith =>
      __$$ExerciseImplCopyWithImpl<_$ExerciseImpl>(this, _$identity);
}

abstract class _Exercise implements Exercise {
  const factory _Exercise({
    required final String id,
    required final String sessionId,
    required final String nombre,
    required final String descripcion,
    required final int series,
    required final int repeticiones,
    required final int descansoSegundos,
    required final int orden,
    final bool completado,
  }) = _$ExerciseImpl;

  @override
  String get id;
  @override
  String get sessionId;
  @override
  String get nombre;
  @override
  String get descripcion;
  @override
  int get series;
  @override
  int get repeticiones;
  @override
  int get descansoSegundos;
  @override
  int get orden;
  @override
  bool get completado;

  /// Create a copy of Exercise
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExerciseImplCopyWith<_$ExerciseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
