import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dashboard_fab_provider.g.dart';

@riverpod
class FabExpanded extends _$FabExpanded {
  @override
  bool build() => false;

  void toggle([bool? value]) {
    state = value ?? !state;
  }

  void set(bool value) {
    state = value;
  }
}