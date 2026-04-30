// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$planRepositoryHash() => r'd5eb5efb33de42727e406e72897da183581ed067';

/// See also [planRepository].
@ProviderFor(planRepository)
final planRepositoryProvider = Provider<PlanRepository>.internal(
  planRepository,
  name: r'planRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$planRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PlanRepositoryRef = ProviderRef<PlanRepository>;
String _$getActivePlanHash() => r'34638a4ea30384148edd8cfa628c79568054369e';

/// See also [getActivePlan].
@ProviderFor(getActivePlan)
final getActivePlanProvider = Provider<GetActivePlan>.internal(
  getActivePlan,
  name: r'getActivePlanProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getActivePlanHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetActivePlanRef = ProviderRef<GetActivePlan>;
String _$activePlanHash() => r'2c3fba1fac1abd9e8e9ab46b90714f5332302726';

/// See also [ActivePlan].
@ProviderFor(ActivePlan)
final activePlanProvider =
    AsyncNotifierProvider<ActivePlan, WeeklyPlan>.internal(
      ActivePlan.new,
      name: r'activePlanProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$activePlanHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ActivePlan = AsyncNotifier<WeeklyPlan>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
