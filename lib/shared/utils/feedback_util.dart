import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';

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
  static void showToast(String message, {Alignment? alignment}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      fontSize: 14.0,
      backgroundColor: Colors.black,
      textColor: Colors.white,
    );
  }
}
