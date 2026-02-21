// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeVm)
const homeVmProvider = HomeVmProvider._();

final class HomeVmProvider extends $AsyncNotifierProvider<HomeVm, HomeVmState> {
  const HomeVmProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'homeVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$homeVmHash();

  @$internal
  @override
  HomeVm create() => HomeVm();
}

String _$homeVmHash() => r'4720627f558eaeec7cc031929de874c08377f6aa';

abstract class _$HomeVm extends $AsyncNotifier<HomeVmState> {
  FutureOr<HomeVmState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<HomeVmState>, HomeVmState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<HomeVmState>, HomeVmState>,
        AsyncValue<HomeVmState>,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
