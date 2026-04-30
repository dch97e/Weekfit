// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$UserProfile {
  String get userId => throw _privateConstructorUsedError;
  Nivel get nivel => throw _privateConstructorUsedError;
  Objetivo get objetivo => throw _privateConstructorUsedError;
  int get diasPorSemana => throw _privateConstructorUsedError;
  int get duracionSesion => throw _privateConstructorUsedError;
  Equipamiento get equipamiento => throw _privateConstructorUsedError;
  String? get limitaciones => throw _privateConstructorUsedError;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserProfileCopyWith<UserProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileCopyWith<$Res> {
  factory $UserProfileCopyWith(
    UserProfile value,
    $Res Function(UserProfile) then,
  ) = _$UserProfileCopyWithImpl<$Res, UserProfile>;
  @useResult
  $Res call({
    String userId,
    Nivel nivel,
    Objetivo objetivo,
    int diasPorSemana,
    int duracionSesion,
    Equipamiento equipamiento,
    String? limitaciones,
  });
}

/// @nodoc
class _$UserProfileCopyWithImpl<$Res, $Val extends UserProfile>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nivel = null,
    Object? objetivo = null,
    Object? diasPorSemana = null,
    Object? duracionSesion = null,
    Object? equipamiento = null,
    Object? limitaciones = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            nivel: null == nivel
                ? _value.nivel
                : nivel // ignore: cast_nullable_to_non_nullable
                      as Nivel,
            objetivo: null == objetivo
                ? _value.objetivo
                : objetivo // ignore: cast_nullable_to_non_nullable
                      as Objetivo,
            diasPorSemana: null == diasPorSemana
                ? _value.diasPorSemana
                : diasPorSemana // ignore: cast_nullable_to_non_nullable
                      as int,
            duracionSesion: null == duracionSesion
                ? _value.duracionSesion
                : duracionSesion // ignore: cast_nullable_to_non_nullable
                      as int,
            equipamiento: null == equipamiento
                ? _value.equipamiento
                : equipamiento // ignore: cast_nullable_to_non_nullable
                      as Equipamiento,
            limitaciones: freezed == limitaciones
                ? _value.limitaciones
                : limitaciones // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserProfileImplCopyWith<$Res>
    implements $UserProfileCopyWith<$Res> {
  factory _$$UserProfileImplCopyWith(
    _$UserProfileImpl value,
    $Res Function(_$UserProfileImpl) then,
  ) = __$$UserProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String userId,
    Nivel nivel,
    Objetivo objetivo,
    int diasPorSemana,
    int duracionSesion,
    Equipamiento equipamiento,
    String? limitaciones,
  });
}

/// @nodoc
class __$$UserProfileImplCopyWithImpl<$Res>
    extends _$UserProfileCopyWithImpl<$Res, _$UserProfileImpl>
    implements _$$UserProfileImplCopyWith<$Res> {
  __$$UserProfileImplCopyWithImpl(
    _$UserProfileImpl _value,
    $Res Function(_$UserProfileImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nivel = null,
    Object? objetivo = null,
    Object? diasPorSemana = null,
    Object? duracionSesion = null,
    Object? equipamiento = null,
    Object? limitaciones = freezed,
  }) {
    return _then(
      _$UserProfileImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        nivel: null == nivel
            ? _value.nivel
            : nivel // ignore: cast_nullable_to_non_nullable
                  as Nivel,
        objetivo: null == objetivo
            ? _value.objetivo
            : objetivo // ignore: cast_nullable_to_non_nullable
                  as Objetivo,
        diasPorSemana: null == diasPorSemana
            ? _value.diasPorSemana
            : diasPorSemana // ignore: cast_nullable_to_non_nullable
                  as int,
        duracionSesion: null == duracionSesion
            ? _value.duracionSesion
            : duracionSesion // ignore: cast_nullable_to_non_nullable
                  as int,
        equipamiento: null == equipamiento
            ? _value.equipamiento
            : equipamiento // ignore: cast_nullable_to_non_nullable
                  as Equipamiento,
        limitaciones: freezed == limitaciones
            ? _value.limitaciones
            : limitaciones // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$UserProfileImpl implements _UserProfile {
  const _$UserProfileImpl({
    required this.userId,
    required this.nivel,
    required this.objetivo,
    required this.diasPorSemana,
    required this.duracionSesion,
    required this.equipamiento,
    this.limitaciones,
  });

  @override
  final String userId;
  @override
  final Nivel nivel;
  @override
  final Objetivo objetivo;
  @override
  final int diasPorSemana;
  @override
  final int duracionSesion;
  @override
  final Equipamiento equipamiento;
  @override
  final String? limitaciones;

  @override
  String toString() {
    return 'UserProfile(userId: $userId, nivel: $nivel, objetivo: $objetivo, diasPorSemana: $diasPorSemana, duracionSesion: $duracionSesion, equipamiento: $equipamiento, limitaciones: $limitaciones)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.nivel, nivel) || other.nivel == nivel) &&
            (identical(other.objetivo, objetivo) ||
                other.objetivo == objetivo) &&
            (identical(other.diasPorSemana, diasPorSemana) ||
                other.diasPorSemana == diasPorSemana) &&
            (identical(other.duracionSesion, duracionSesion) ||
                other.duracionSesion == duracionSesion) &&
            (identical(other.equipamiento, equipamiento) ||
                other.equipamiento == equipamiento) &&
            (identical(other.limitaciones, limitaciones) ||
                other.limitaciones == limitaciones));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    nivel,
    objetivo,
    diasPorSemana,
    duracionSesion,
    equipamiento,
    limitaciones,
  );

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      __$$UserProfileImplCopyWithImpl<_$UserProfileImpl>(this, _$identity);
}

abstract class _UserProfile implements UserProfile {
  const factory _UserProfile({
    required final String userId,
    required final Nivel nivel,
    required final Objetivo objetivo,
    required final int diasPorSemana,
    required final int duracionSesion,
    required final Equipamiento equipamiento,
    final String? limitaciones,
  }) = _$UserProfileImpl;

  @override
  String get userId;
  @override
  Nivel get nivel;
  @override
  Objetivo get objetivo;
  @override
  int get diasPorSemana;
  @override
  int get duracionSesion;
  @override
  Equipamiento get equipamiento;
  @override
  String? get limitaciones;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
