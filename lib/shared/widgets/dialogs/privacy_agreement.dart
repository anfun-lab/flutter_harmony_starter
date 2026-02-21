import 'dart:io';

import 'package:flutter_harmony_starter/core/config/common.dart';
import 'package:flutter_harmony_starter/core/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_harmony_starter/core/router/routes.dart';

class PrivacyAgreementDialog extends HookWidget {
  final void Function() onTap;
  final Function()? agree;

  static Future<bool> show(
      {void Function()? agreeClick, required BuildContext context}) async {
    //先查是否有邀请人
    return await showDialog(
      context: context,
      barrierDismissible: false,
      useSafeArea: false,
      builder: (context) {
        return PrivacyAgreementDialog(
          onTap: () {},
          agree: agreeClick,
        );
      },
    );
  }

  const PrivacyAgreementDialog({
    super.key,
    this.agree,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final styles = Styles.of(context);

    return Center(
      child: Container(
        width: 300.w,
        decoration: BoxDecoration(
          color: styles.colorBackground,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            20.w.verticalSpace,
            Text(
              '用户协议与隐私政策',
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            6.w.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      text:
                          '    欢迎使用星启同程!\n    感谢您选择星启同程 APP!我们非常重视您的个人信息和隐私保护，并郑重提醒您：为向您提供图片认证、分享、语音交互或与您的网络设备相关的功能或服务，我们需要获取您的设备信息、摄像头、麦克风、相册等敏感权限。但上述权限均需经过您明示授权后开启且仅能为实现上述特定服务或功能而使用。您可以随时更改您的授权范围。更多内容请您充分阅读并查询',
                      style: TextStyle(
                        fontSize: 12.sp,
                        height: 1.4,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                      children: [
                        TextSpan(
                            text: '\n\n您可阅读',
                            style: TextStyle(fontSize: 12.sp)),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: InkWell(
                            onTap: () {
                              context.push(Routes.webview,
                                  extra: {"url": userAgreementUrl});
                            },
                            child: Text(
                              '《用户协议》',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xffEF64AB),
                              ),
                            ),
                          ),
                        ),
                        TextSpan(text: '和', style: TextStyle(fontSize: 12.sp)),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: InkWell(
                            onTap: () {
                              context.push(Routes.webview, extra: {
                                "url": privacyAgreementUrl,
                              });
                            },
                            child: Text(
                              '《隐私协议》',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xffEF64AB),
                              ),
                            ),
                          ),
                        ),
                        TextSpan(
                          text: '了解详情信息',
                          style: TextStyle(fontSize: 12.sp),
                        ),
                      ],
                    ),
                  ),
                  20.w.verticalSpace,
                ],
              ),
            ),
            6.w.verticalSpace,
            SizedBox(
              height: 60.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 110.w,
                    height: 36.h,
                    child: FilledButton(
                      onPressed: () {
                        exit(0);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                      ),
                      child: Text(
                        '拒绝',
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 110.w,
                    height: 36.h,
                    child: FilledButton(
                      onPressed: () {
                        context.pop(true);
                        if (agree != null) {
                          agree!();
                        }
                      },
                      child: Text(
                        '同意',
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
