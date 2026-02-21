import 'package:flutter_harmony_starter/data/models/lib/data/models/api_result.dart';
import 'package:flutter_harmony_starter/shared/utils/feedback_util.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AuthInterceptor extends Interceptor {
  final Ref ref;

  AuthInterceptor(this.ref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.uri.toString().contains("upload")) {
      options.headers['content-type'] = "multipart/form-data";
    } else {
      options.headers['content-type'] = "application/json";
    }
    if (!kReleaseMode) {
      debugPrint("\r\n【headers】${options.headers} Params: ${options.data}");
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    if (response.data is ResponseBody || response is ResponseBody) {
      handler.next(response);
      return;
    }
    if (!kReleaseMode) {
      debugPrint(
        "【request_url】 ${response.realUri} \r\n 【result】$response \r\n ",
      );
    }
    var resp = ApiResult.fromJson(response.data, (json) => null);
    if (resp.code == 200) {
      handler.next(response);
    } else {
      ToastUtil.showToast(resp.msg ?? '系统异常，请稍后再试');
      handler.reject(
        DioException(
          response: response,
          error: resp.data,
          message: resp.msg ?? '系统异常，请稍后再试',
          requestOptions: response.requestOptions,
        ),
      );
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint(err.message ?? '');
    handler.reject(err);
  }
}
