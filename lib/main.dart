import 'package:flutter_harmony_starter/core/di/providers.dart';
import 'package:flutter_harmony_starter/gen/strings.g.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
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
import 'package:toastification/toastification.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  final prefs = await SharedPreferences.getInstance();

  final savedLocale = prefs.getString('app_locale');
  if (savedLocale == 'zh') {
    await LocaleSettings.setLocale(AppLocale.zh);
  } else if (savedLocale == 'en') {
    await LocaleSettings.setLocale(AppLocale.en);
  } else {
    await LocaleSettings.useDeviceLocale();
  }

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWith((ref) => prefs),
      ],
      child: ToastificationWrapper(
        child: TranslationProvider(
          child: const MyApp(),
        ),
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
        locale: TranslationProvider.of(context).flutterLocale, // use provider
        supportedLocales: AppLocaleUtils.supportedLocales,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        builder: (context, child) => AppStartupWidget(
          onLoaded: (context) => easyLoading(context, child),
        ),
      ),
    );
  }
}
