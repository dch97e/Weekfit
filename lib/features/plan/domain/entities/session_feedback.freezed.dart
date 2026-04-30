// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_feedback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SessionFeedback {
  String get sessionId => throw _privateConstructorUsedError;
  Valoracion get valoracion => throw _privateConstructorUsedError;
  String? get comentario => throw _privateConstructorUsedError;

  /// Create a copy of SessionFeedback
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SessionFeedbackCopyWith<SessionFeedback> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionFeedbackCopyWith<$Res> {
  factory $SessionFeedbackCopyWith(
    SessionFeedback value,
    $Res Function(SessionFeedback) then,
  ) = _$SessionFeedbackCopyWithImpl<$Res, SessionFeedback>;
  @useResult
  $Res call({String sessionId, Valoracion valoracion, String? comentario});
}

/// @nodoc
class _$SessionFeedbackCopyWithImpl<$Res, $Val extends SessionFeedback>
    implements $SessionFeedbackCopyWith<$Res> {
  _$SessionFeedbackCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SessionFeedback
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? valoracion = null,
    Object? comentario = freezed,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as String,
            valoracion: null == valoracion
                ? _value.valoracion
                : valoracion // ignore: cast_nullable_to_non_nullable
                      as Valoracion,
            comentario: freezed == comentario
                ? _value.comentario
                : comentario // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SessionFeedbackImplCopyWith<$Res>
    implements $SessionFeedbackCopyWith<$Res> {
  factory _$$SessionFeedbackImplCopyWith(
    _$SessionFeedbackImpl value,
    $Res Function(_$SessionFeedbackImpl) then,
  ) = __$$SessionFeedbackImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String sessionId, Valoracion valoracion, String? comentario});
}

/// @nodoc
class __$$SessionFeedbackImplCopyWithImpl<$Res>
    extends _$SessionFeedbackCopyWithImpl<$Res, _$SessionFeedbackImpl>
    implements _$$SessionFeedbackImplCopyWith<$Res> {
  __$$SessionFeedbackImplCopyWithImpl(
    _$SessionFeedbackImpl _value,
    $Res Function(_$SessionFeedbackImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SessionFeedback
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? valoracion = null,
    Object? comentario = freezed,
  }) {
    return _then(
      _$SessionFeedbackImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String,
        valoracion: null == valoracion
            ? _value.valoracion
            : valoracion // ignore: cast_nullable_to_non_nullable
                  as Valoracion,
        comentario: freezed == comentario
            ? _value.comentario
            : comentario // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$SessionFeedbackImpl implements _SessionFeedback {
  const _$SessionFeedbackImpl({
    required this.sessionId,
    required this.valoracion,
    this.comentario,
  });

  @override
  final String sessionId;
  @override
  final Valoracion valoracion;
  @override
  final String? comentario;

  @override
  String toString() {
    return 'SessionFeedback(sessionId: $sessionId, valoracion: $valoracion, comentario: $comentario)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionFeedbackImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.valoracion, valoracion) ||
                other.valoracion == valoracion) &&
            (identical(other.comentario, comentario) ||
                other.comentario == comentario));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, sessionId, valoracion, comentario);

  /// Create a copy of SessionFeedback
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionFeedbackImplCopyWith<_$SessionFeedbackImpl> get copyWith =>
      __$$SessionFeedbackImplCopyWithImpl<_$SessionFeedbackImpl>(
        this,
        _$identity,
      );
}

abstract class _SessionFeedback implements SessionFeedback {
  const factory _SessionFeedback({
    required final String sessionId,
    required final Valoracion valoracion,
    final String? comentario,
  }) = _$SessionFeedbackImpl;

  @override
  String get sessionId;
  @override
  Valoracion get valoracion;
  @override
  String? get comentario;

  /// Create a copy of SessionFeedback
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionFeedbackImplCopyWith<_$SessionFeedbackImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
