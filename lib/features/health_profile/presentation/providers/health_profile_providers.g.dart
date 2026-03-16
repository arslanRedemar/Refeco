// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_profile_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$healthProfileRepositoryHash() =>
    r'96e1ef0fe78dda2612c3547a11ecffa044266c83';

/// See also [healthProfileRepository].
@ProviderFor(healthProfileRepository)
final healthProfileRepositoryProvider =
    AutoDisposeProvider<HealthProfileRepository>.internal(
      healthProfileRepository,
      name: r'healthProfileRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$healthProfileRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef HealthProfileRepositoryRef =
    AutoDisposeProviderRef<HealthProfileRepository>;
String _$activeHealthProfileHash() =>
    r'16de4c305333dd3d56f6b9f6ea80d50e4d846368';

/// See also [activeHealthProfile].
@ProviderFor(activeHealthProfile)
final activeHealthProfileProvider =
    AutoDisposeFutureProvider<HealthProfileWithRestrictions?>.internal(
      activeHealthProfile,
      name: r'activeHealthProfileProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$activeHealthProfileHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ActiveHealthProfileRef =
    AutoDisposeFutureProviderRef<HealthProfileWithRestrictions?>;
String _$allRestrictionsHash() => r'bdd996bfdd84a68aa2566008c85fa978b78fc323';

/// See also [allRestrictions].
@ProviderFor(allRestrictions)
final allRestrictionsProvider =
    AutoDisposeFutureProvider<List<HealthRestriction>>.internal(
      allRestrictions,
      name: r'allRestrictionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allRestrictionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllRestrictionsRef =
    AutoDisposeFutureProviderRef<List<HealthRestriction>>;
String _$allProfilesHash() => r'6d797e2c7dcef59b78f51bc8e001a3d40b4fb4e7';

/// See also [allProfiles].
@ProviderFor(allProfiles)
final allProfilesProvider =
    AutoDisposeFutureProvider<List<HealthProfile>>.internal(
      allProfiles,
      name: r'allProfilesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allProfilesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllProfilesRef = AutoDisposeFutureProviderRef<List<HealthProfile>>;
String _$healthProfileNotifierHash() =>
    r'20b33dfa8de2ddb501c3ab7a524fa05844eb862f';

/// See also [HealthProfileNotifier].
@ProviderFor(HealthProfileNotifier)
final healthProfileNotifierProvider =
    AutoDisposeNotifierProvider<HealthProfileNotifier, void>.internal(
      HealthProfileNotifier.new,
      name: r'healthProfileNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$healthProfileNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$HealthProfileNotifier = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
