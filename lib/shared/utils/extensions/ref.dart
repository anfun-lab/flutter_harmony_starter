import 'dart:async';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension RefExtension on Ref {
  /// 封装 keepAlive 和取消逻辑
  /// 返回一个 CancelToken，并在 dispose 时自动取消
  CancelToken setupAutoDisposeWithTimeout({
    Duration timeout = const Duration(seconds: 30),
  }) {
    final cancelToken = CancelToken();
    final link = keepAlive();
    Timer? timer;

    onDispose(() {
      cancelToken.cancel();
      timer?.cancel();
    });

    onCancel(() {
      timer = Timer(timeout, () {
        link.close();
      });
    });

    onResume(() {
      timer?.cancel();
    });

    return cancelToken;
  }

  CancelToken setupAutoDispose() {
    final cancelToken = CancelToken();
    final link = keepAlive();
    onDispose(() {
      cancelToken.cancel();
      link.close();
    });
    return cancelToken;
  }
}
