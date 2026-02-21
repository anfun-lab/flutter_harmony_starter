import 'package:flutter_harmony_starter/features/common/screens/webview_page.dart';
import 'package:flutter_harmony_starter/shared/widgets/root_shell.dart';
import 'package:go_transitions/go_transitions.dart';
import 'package:flutter_harmony_starter/features/splash/screens/splash_page.dart';
import 'package:go_router/go_router.dart';

class Routes {
  Routes._();

  static const String root = '/';

  static const String splash = '/splash';
  static const String webview = '/webview';

  static final _defaultPageBuilder = GoTransitions.cupertino;

  static final routes = [
    GoRoute(
      path: Routes.splash,
      builder: (context, state) => const SplashPage(),
      pageBuilder: _defaultPageBuilder.call,
    ),
    GoRoute(
      path: Routes.webview,
      builder: (context, state) {
        var map = state.extra as Map<String, dynamic>?;
        return WebviewPage(url: map?['url']);
      },
      pageBuilder: _defaultPageBuilder.call,
    ),
    GoRoute(
      path: Routes.root,
      builder: (context, state) => const RootShell(),
      pageBuilder: GoTransitions.fade.call,
    ),
  ];
}
