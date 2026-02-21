import 'package:dio/dio.dart';
import 'package:flutter_harmony_starter/application.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_harmony_starter/core/services/logger.dart';

// 拦截器（自动加 token、日志、错误处理）
import 'interceptors/auth_interceptor.dart';

part 'providers.g.dart';

// ===========================================================================
// 1. SharedPreferences
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) => throw UnimplementedError();

// ===========================================================================
// 2. Dio 基础实例
@riverpod
Dio dio(Ref ref) {
  final dio = Dio()
    ..options = BaseOptions(
      baseUrl: Application.config.baseUrl, // ← 改成你的
      followRedirects: false,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(minutes: 12),
      headers: {'Content-Type': 'application/json'},
    );

  // 添加拦截器
  dio.interceptors.addAll([AuthInterceptor(ref)]);

  // 开发环境打印请求（可选）
  if (bool.fromEnvironment('dart.vm.product') == false) {
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (obj) => logger.d('🌐 $obj'),
      ),
    );
  }

  return dio;
}

// ===========================================================================

// 3. 所有 Retrofit API 实例

// ===========================================================================

// 5. 全局业务服务
