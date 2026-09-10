// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_fab_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FabExpanded)
final fabExpandedProvider = FabExpandedProvider._();

final class FabExpandedProvider extends $NotifierProvider<FabExpanded, bool> {
  FabExpandedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fabExpandedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fabExpandedHash();

  @$internal
  @override
  FabExpanded create() => FabExpanded();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$fabExpandedHash() => r'e384b58d3edcfa22f8fc64715a114b9041e665ff';

abstract class _$FabExpanded extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
