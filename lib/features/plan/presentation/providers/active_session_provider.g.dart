// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$activeSessionExercisesHash() =>
    r'c19031276883d760abff1f7ae4290145afbb4603';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$ActiveSessionExercises
    extends BuildlessAutoDisposeNotifier<List<Exercise>> {
  late final String sessionId;

  List<Exercise> build(String sessionId);
}

/// See also [ActiveSessionExercises].
@ProviderFor(ActiveSessionExercises)
const activeSessionExercisesProvider = ActiveSessionExercisesFamily();

/// See also [ActiveSessionExercises].
class ActiveSessionExercisesFamily extends Family<List<Exercise>> {
  /// See also [ActiveSessionExercises].
  const ActiveSessionExercisesFamily();

  /// See also [ActiveSessionExercises].
  ActiveSessionExercisesProvider call(String sessionId) {
    return ActiveSessionExercisesProvider(sessionId);
  }

  @override
  ActiveSessionExercisesProvider getProviderOverride(
    covariant ActiveSessionExercisesProvider provider,
  ) {
    return call(provider.sessionId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'activeSessionExercisesProvider';
}

/// See also [ActiveSessionExercises].
class ActiveSessionExercisesProvider
    extends
        AutoDisposeNotifierProviderImpl<
          ActiveSessionExercises,
          List<Exercise>
        > {
  /// See also [ActiveSessionExercises].
  ActiveSessionExercisesProvider(String sessionId)
    : this._internal(
        () => ActiveSessionExercises()..sessionId = sessionId,
        from: activeSessionExercisesProvider,
        name: r'activeSessionExercisesProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$activeSessionExercisesHash,
        dependencies: ActiveSessionExercisesFamily._dependencies,
        allTransitiveDependencies:
            ActiveSessionExercisesFamily._allTransitiveDependencies,
        sessionId: sessionId,
      );

  ActiveSessionExercisesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.sessionId,
  }) : super.internal();

  final String sessionId;

  @override
  List<Exercise> runNotifierBuild(covariant ActiveSessionExercises notifier) {
    return notifier.build(sessionId);
  }

  @override
  Override overrideWith(ActiveSessionExercises Function() create) {
    return ProviderOverride(
      origin: this,
      override: ActiveSessionExercisesProvider._internal(
        () => create()..sessionId = sessionId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        sessionId: sessionId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<ActiveSessionExercises, List<Exercise>>
  createElement() {
    return _ActiveSessionExercisesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ActiveSessionExercisesProvider &&
        other.sessionId == sessionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, sessionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ActiveSessionExercisesRef
    on AutoDisposeNotifierProviderRef<List<Exercise>> {
  /// The parameter `sessionId` of this provider.
  String get sessionId;
}

class _ActiveSessionExercisesProviderElement
    extends
        AutoDisposeNotifierProviderElement<
          ActiveSessionExercises,
          List<Exercise>
        >
    with ActiveSessionExercisesRef {
  _ActiveSessionExercisesProviderElement(super.provider);

  @override
  String get sessionId => (origin as ActiveSessionExercisesProvider).sessionId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
