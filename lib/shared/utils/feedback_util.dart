import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:toastification/toastification.dart';

class LoadingUtil {
  static TransitionBuilder init() {
    Future.microtask(() {
      EasyLoading.instance
        ..userInteractions = false
        ..maskColor = Colors.transparent
        ..maskType = EasyLoadingMaskType.custom
        ..indicatorType = EasyLoadingIndicatorType.ring
        ..lineWidth = 3;
    });
    return EasyLoading.init();
  }

  static void showLoading({String? msg = '加载中...'}) {
    EasyLoading.show(status: msg);
  }

  static void hideLoading() {
    EasyLoading.dismiss();
  }

  static void dismiss() {
    EasyLoading.dismiss();
  }
}

class ToastUtil {
  // static void showToast(String message, {EasyLoadingToastPosition? alignment}) {
  //   EasyLoading.showToast(
  //     message,
  //     toastPosition: alignment ?? EasyLoadingToastPosition.bottom,
  //   );
  // }

  static void showToast(
    String message, {
    Alignment? alignment,
    BuildContext? context,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.simple,
      title: Text(message),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 4),
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      borderRadius: BorderRadius.circular(100.0),
      boxShadow: lowModeShadow,
      closeButton: ToastCloseButton(showType: CloseButtonShowType.none),
      closeOnClick: false,
      pauseOnHover: false,
      applyBlurEffect: true,
      showIcon: false,
    );
  }

  static void error(
    String message, {
    Alignment? alignment,
    BuildContext? context,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.flat,
      animationDuration: Duration(milliseconds: 300),
      title: Text("错误"),
      description: Text(message),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 4),
      borderRadius: BorderRadius.circular(100.0),
      boxShadow: lowModeShadow,
    );
  }

  static void success(
    String message, {
    String? title,
    Alignment? alignment,
    BuildContext? context,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.flat,
      animationDuration: Duration(milliseconds: 300),
      title: Text(title ?? "提示"),
      description: Text(message),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 4),
      borderRadius: BorderRadius.circular(100.0),
      boxShadow: lowModeShadow,
    );
  }
}
