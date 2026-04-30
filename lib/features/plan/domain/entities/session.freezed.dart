// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Session {
  String get id => throw _privateConstructorUsedError;
  String get nombre => throw _privateConstructorUsedError;
  int get diaNumero => throw _privateConstructorUsedError;
  String get diaNombre => throw _privateConstructorUsedError;
  int get duracionEstimadaMin => throw _privateConstructorUsedError;
  SessionEstado get estado => throw _privateConstructorUsedError;
  List<Exercise> get exercises => throw _privateConstructorUsedError;

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SessionCopyWith<Session> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionCopyWith<$Res> {
  factory $SessionCopyWith(Session value, $Res Function(Session) then) =
      _$SessionCopyWithImpl<$Res, Session>;
  @useResult
  $Res call({
    String id,
    String nombre,
    int diaNumero,
    String diaNombre,
    int duracionEstimadaMin,
    SessionEstado estado,
    List<Exercise> exercises,
  });
}

/// @nodoc
class _$SessionCopyWithImpl<$Res, $Val extends Session>
    implements $SessionCopyWith<$Res> {
  _$SessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nombre = null,
    Object? diaNumero = null,
    Object? diaNombre = null,
    Object? duracionEstimadaMin = null,
    Object? estado = null,
    Object? exercises = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            nombre: null == nombre
                ? _value.nombre
                : nombre // ignore: cast_nullable_to_non_nullable
                      as String,
            diaNumero: null == diaNumero
                ? _value.diaNumero
                : diaNumero // ignore: cast_nullable_to_non_nullable
                      as int,
            diaNombre: null == diaNombre
                ? _value.diaNombre
                : diaNombre // ignore: cast_nullable_to_non_nullable
                      as String,
            duracionEstimadaMin: null == duracionEstimadaMin
                ? _value.duracionEstimadaMin
                : duracionEstimadaMin // ignore: cast_nullable_to_non_nullable
                      as int,
            estado: null == estado
                ? _value.estado
                : estado // ignore: cast_nullable_to_non_nullable
                      as SessionEstado,
            exercises: null == exercises
                ? _value.exercises
                : exercises // ignore: cast_nullable_to_non_nullable
                      as List<Exercise>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SessionImplCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory _$$SessionImplCopyWith(
    _$SessionImpl value,
    $Res Function(_$SessionImpl) then,
  ) = __$$SessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String nombre,
    int diaNumero,
    String diaNombre,
    int duracionEstimadaMin,
    SessionEstado estado,
    List<Exercise> exercises,
  });
}

/// @nodoc
class __$$SessionImplCopyWithImpl<$Res>
    extends _$SessionCopyWithImpl<$Res, _$SessionImpl>
    implements _$$SessionImplCopyWith<$Res> {
  __$$SessionImplCopyWithImpl(
    _$SessionImpl _value,
    $Res Function(_$SessionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nombre = null,
    Object? diaNumero = null,
    Object? diaNombre = null,
    Object? duracionEstimadaMin = null,
    Object? estado = null,
    Object? exercises = null,
  }) {
    return _then(
      _$SessionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        nombre: null == nombre
            ? _value.nombre
            : nombre // ignore: cast_nullable_to_non_nullable
                  as String,
        diaNumero: null == diaNumero
            ? _value.diaNumero
            : diaNumero // ignore: cast_nullable_to_non_nullable
                  as int,
        diaNombre: null == diaNombre
            ? _value.diaNombre
            : diaNombre // ignore: cast_nullable_to_non_nullable
                  as String,
        duracionEstimadaMin: null == duracionEstimadaMin
            ? _value.duracionEstimadaMin
            : duracionEstimadaMin // ignore: cast_nullable_to_non_nullable
                  as int,
        estado: null == estado
            ? _value.estado
            : estado // ignore: cast_nullable_to_non_nullable
                  as SessionEstado,
        exercises: null == exercises
            ? _value._exercises
            : exercises // ignore: cast_nullable_to_non_nullable
                  as List<Exercise>,
      ),
    );
  }
}

/// @nodoc

class _$SessionImpl implements _Session {
  const _$SessionImpl({
    required this.id,
    required this.nombre,
    required this.diaNumero,
    required this.diaNombre,
    required this.duracionEstimadaMin,
    this.estado = SessionEstado.pendiente,
    final List<Exercise> exercises = const <Exercise>[],
  }) : _exercises = exercises;

  @override
  final String id;
  @override
  final String nombre;
  @override
  final int diaNumero;
  @override
  final String diaNombre;
  @override
  final int duracionEstimadaMin;
  @override
  @JsonKey()
  final SessionEstado estado;
  final List<Exercise> _exercises;
  @override
  @JsonKey()
  List<Exercise> get exercises {
    if (_exercises is EqualUnmodifiableListView) return _exercises;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exercises);
  }

  @override
  String toString() {
    return 'Session(id: $id, nombre: $nombre, diaNumero: $diaNumero, diaNombre: $diaNombre, duracionEstimadaMin: $duracionEstimadaMin, estado: $estado, exercises: $exercises)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nombre, nombre) || other.nombre == nombre) &&
            (identical(other.diaNumero, diaNumero) ||
                other.diaNumero == diaNumero) &&
            (identical(other.diaNombre, diaNombre) ||
                other.diaNombre == diaNombre) &&
            (identical(other.duracionEstimadaMin, duracionEstimadaMin) ||
                other.duracionEstimadaMin == duracionEstimadaMin) &&
            (identical(other.estado, estado) || other.estado == estado) &&
            const DeepCollectionEquality().equals(
              other._exercises,
              _exercises,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    nombre,
    diaNumero,
    diaNombre,
    duracionEstimadaMin,
    estado,
    const DeepCollectionEquality().hash(_exercises),
  );

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionImplCopyWith<_$SessionImpl> get copyWith =>
      __$$SessionImplCopyWithImpl<_$SessionImpl>(this, _$identity);
}

abstract class _Session implements Session {
  const factory _Session({
    required final String id,
    required final String nombre,
    required final int diaNumero,
    required final String diaNombre,
    required final int duracionEstimadaMin,
    final SessionEstado estado,
    final List<Exercise> exercises,
  }) = _$SessionImpl;

  @override
  String get id;
  @override
  String get nombre;
  @override
  int get diaNumero;
  @override
  String get diaNombre;
  @override
  int get duracionEstimadaMin;
  @override
  SessionEstado get estado;
  @override
  List<Exercise> get exercises;

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionImplCopyWith<_$SessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
