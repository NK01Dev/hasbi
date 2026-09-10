// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_transaction_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AddTransactionNotifier)
final addTransactionProvider = AddTransactionNotifierFamily._();

final class AddTransactionNotifierProvider
    extends $NotifierProvider<AddTransactionNotifier, AddTransactionState> {
  AddTransactionNotifierProvider._({
    required AddTransactionNotifierFamily super.from,
    required TransactionType super.argument,
  }) : super(
         retry: null,
         name: r'addTransactionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$addTransactionNotifierHash();

  @override
  String toString() {
    return r'addTransactionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AddTransactionNotifier create() => AddTransactionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AddTransactionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AddTransactionState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AddTransactionNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$addTransactionNotifierHash() =>
    r'b58d6b2f4e5b9c571be3bda5e7fd33528d3572ba';

final class AddTransactionNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          AddTransactionNotifier,
          AddTransactionState,
          AddTransactionState,
          AddTransactionState,
          TransactionType
        > {
  AddTransactionNotifierFamily._()
    : super(
        retry: null,
        name: r'addTransactionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AddTransactionNotifierProvider call(TransactionType transactionType) =>
      AddTransactionNotifierProvider._(argument: transactionType, from: this);

  @override
  String toString() => r'addTransactionProvider';
}

abstract class _$AddTransactionNotifier extends $Notifier<AddTransactionState> {
  late final _$args = ref.$arg as TransactionType;
  TransactionType get transactionType => _$args;

  AddTransactionState build(TransactionType transactionType);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AddTransactionState, AddTransactionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AddTransactionState, AddTransactionState>,
              AddTransactionState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
