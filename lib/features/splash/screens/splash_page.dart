import 'package:flutter_harmony_starter/core/di/providers.dart';
import 'package:flutter_harmony_starter/core/router/router.dart';
import 'package:flutter_harmony_starter/core/router/routes.dart';
import 'package:flutter_harmony_starter/shared/widgets/dialogs/privacy_agreement.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      checkAgreement();
    });
  }

  void init() async {
    // 这里可以做一些初始化操作，比如预加载数据、检查更新等
    ref.read(routerProvider).replace(Routes.root);
  }

  void checkAgreement() async {
    final sharedPreferences = ref.read(sharedPreferencesProvider);
    var isAgreementConfirm = sharedPreferences.getBool('is_agreement');

    // 如果没有同意协议就弹出协议对话框
    if (isAgreementConfirm != true) {
      isAgreementConfirm = await PrivacyAgreementDialog.show(
        context: context,
        agreeClick: () {
          sharedPreferences.setBool('is_agreement', true);
        },
      );
    }

    if (isAgreementConfirm == true) {
      init();
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FlutterLogo(size: 72),
            SizedBox(height: 16),
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('正在初始化...'),
          ],
        ),
      ),
    );
  }
}
