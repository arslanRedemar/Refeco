// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dri_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$driRawDataHash() => r'8a0d7a64653a713d44792b7ce5b43db994356289';

/// See also [driRawData].
@ProviderFor(driRawData)
final driRawDataProvider =
    AutoDisposeFutureProvider<Map<String, dynamic>>.internal(
      driRawData,
      name: r'driRawDataProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$driRawDataHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DriRawDataRef = AutoDisposeFutureProviderRef<Map<String, dynamic>>;
String _$diseaseGuidelinesRawHash() =>
    r'eac35b7d479f714398360435c2c989b296d5b475';

/// See also [diseaseGuidelinesRaw].
@ProviderFor(diseaseGuidelinesRaw)
final diseaseGuidelinesRawProvider =
    AutoDisposeFutureProvider<List<dynamic>>.internal(
      diseaseGuidelinesRaw,
      name: r'diseaseGuidelinesRawProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$diseaseGuidelinesRawHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DiseaseGuidelinesRawRef = AutoDisposeFutureProviderRef<List<dynamic>>;
String _$personalizedDriHash() => r'bcdb4ee0a13ab6af2ed325b2e282a81d9b6310f9';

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

/// See also [personalizedDri].
@ProviderFor(personalizedDri)
const personalizedDriProvider = PersonalizedDriFamily();

/// See also [personalizedDri].
class PersonalizedDriFamily extends Family<AsyncValue<DriResult?>> {
  /// See also [personalizedDri].
  const PersonalizedDriFamily();

  /// See also [personalizedDri].
  PersonalizedDriProvider call(HealthProfile profile) {
    return PersonalizedDriProvider(profile);
  }

  @override
  PersonalizedDriProvider getProviderOverride(
    covariant PersonalizedDriProvider provider,
  ) {
    return call(provider.profile);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'personalizedDriProvider';
}

/// See also [personalizedDri].
class PersonalizedDriProvider extends AutoDisposeFutureProvider<DriResult?> {
  /// See also [personalizedDri].
  PersonalizedDriProvider(HealthProfile profile)
    : this._internal(
        (ref) => personalizedDri(ref as PersonalizedDriRef, profile),
        from: personalizedDriProvider,
        name: r'personalizedDriProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$personalizedDriHash,
        dependencies: PersonalizedDriFamily._dependencies,
        allTransitiveDependencies:
            PersonalizedDriFamily._allTransitiveDependencies,
        profile: profile,
      );

  PersonalizedDriProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.profile,
  }) : super.internal();

  final HealthProfile profile;

  @override
  Override overrideWith(
    FutureOr<DriResult?> Function(PersonalizedDriRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PersonalizedDriProvider._internal(
        (ref) => create(ref as PersonalizedDriRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        profile: profile,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<DriResult?> createElement() {
    return _PersonalizedDriProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PersonalizedDriProvider && other.profile == profile;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, profile.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PersonalizedDriRef on AutoDisposeFutureProviderRef<DriResult?> {
  /// The parameter `profile` of this provider.
  HealthProfile get profile;
}

class _PersonalizedDriProviderElement
    extends AutoDisposeFutureProviderElement<DriResult?>
    with PersonalizedDriRef {
  _PersonalizedDriProviderElement(super.provider);

  @override
  HealthProfile get profile => (origin as PersonalizedDriProvider).profile;
}

String _$diseaseGuidelinesForProfileHash() =>
    r'78da6bd8bba1eb56639f75718975431cff4d3b13';

/// See also [diseaseGuidelinesForProfile].
@ProviderFor(diseaseGuidelinesForProfile)
const diseaseGuidelinesForProfileProvider = DiseaseGuidelinesForProfileFamily();

/// See also [diseaseGuidelinesForProfile].
class DiseaseGuidelinesForProfileFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [diseaseGuidelinesForProfile].
  const DiseaseGuidelinesForProfileFamily();

  /// See also [diseaseGuidelinesForProfile].
  DiseaseGuidelinesForProfileProvider call(HealthProfile profile) {
    return DiseaseGuidelinesForProfileProvider(profile);
  }

  @override
  DiseaseGuidelinesForProfileProvider getProviderOverride(
    covariant DiseaseGuidelinesForProfileProvider provider,
  ) {
    return call(provider.profile);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'diseaseGuidelinesForProfileProvider';
}

/// See also [diseaseGuidelinesForProfile].
class DiseaseGuidelinesForProfileProvider
    extends AutoDisposeFutureProvider<List<Map<String, dynamic>>> {
  /// See also [diseaseGuidelinesForProfile].
  DiseaseGuidelinesForProfileProvider(HealthProfile profile)
    : this._internal(
        (ref) => diseaseGuidelinesForProfile(
          ref as DiseaseGuidelinesForProfileRef,
          profile,
        ),
        from: diseaseGuidelinesForProfileProvider,
        name: r'diseaseGuidelinesForProfileProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$diseaseGuidelinesForProfileHash,
        dependencies: DiseaseGuidelinesForProfileFamily._dependencies,
        allTransitiveDependencies:
            DiseaseGuidelinesForProfileFamily._allTransitiveDependencies,
        profile: profile,
      );

  DiseaseGuidelinesForProfileProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.profile,
  }) : super.internal();

  final HealthProfile profile;

  @override
  Override overrideWith(
    FutureOr<List<Map<String, dynamic>>> Function(
      DiseaseGuidelinesForProfileRef provider,
    )
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DiseaseGuidelinesForProfileProvider._internal(
        (ref) => create(ref as DiseaseGuidelinesForProfileRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        profile: profile,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Map<String, dynamic>>> createElement() {
    return _DiseaseGuidelinesForProfileProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DiseaseGuidelinesForProfileProvider &&
        other.profile == profile;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, profile.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DiseaseGuidelinesForProfileRef
    on AutoDisposeFutureProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `profile` of this provider.
  HealthProfile get profile;
}

class _DiseaseGuidelinesForProfileProviderElement
    extends AutoDisposeFutureProviderElement<List<Map<String, dynamic>>>
    with DiseaseGuidelinesForProfileRef {
  _DiseaseGuidelinesForProfileProviderElement(super.provider);

  @override
  HealthProfile get profile =>
      (origin as DiseaseGuidelinesForProfileProvider).profile;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
