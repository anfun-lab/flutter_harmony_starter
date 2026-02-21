
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_provider.g.dart';
part 'home_provider.freezed.dart';

@freezed
class HomeVmState with _$HomeVmState {
  const factory HomeVmState() = _HomeVmState;
}

@riverpod
class HomeVm extends _$HomeVm {
  @override
  FutureOr<HomeVmState> build() {
    return HomeVmState();
  }
}
