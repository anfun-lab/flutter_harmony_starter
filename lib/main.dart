import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_harmony_starter/core/di/providers.dart';
import 'package:flutter_harmony_starter/generated/codegen_loader.g.dart';
import 'package:go_transitions/go_transitions.dart';
import 'package:flutter_harmony_starter/shared/utils/feedback_util.dart';
import 'package:flutter_harmony_starter/shared/providers/theme_provider.dart';
import 'package:flutter_harmony_starter/shared/widgets/app_startup_widget.dart';
import 'package:flutter_harmony_starter/core/router/router.dart';
import 'package:flutter_harmony_starter/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // 初始化 easy_localization
  await EasyLocalization.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWith((ref) => prefs),
      ],
      child: EasyLocalization(
        supportedLocales: [
          const Locale('en'),
          const Locale('zh'),
        ],
        fallbackLocale: const Locale('zh'),
        useFallbackTranslations: true,
        assetLoader: CodegenLoader(),
        path: "assets/translations",
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final easyLoading = LoadingUtil.init();
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeProvider);

    GoTransition.defaultCurve = Curves.easeInOut;
    GoTransition.defaultDuration = const Duration(milliseconds: 600);

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      child: MaterialApp.router(
        title: 'Flutter Starter',
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeMode,
        routerConfig: router,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        builder: (context, child) => AppStartupWidget(
          onLoaded: (context) => easyLoading(context, child),
        ),
      ),
    );
  }
}
