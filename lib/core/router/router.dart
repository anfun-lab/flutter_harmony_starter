import 'package:flutter_harmony_starter/core/router/routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final routerKey = GlobalKey<NavigatorState>(debugLabel: 'routerKey');

  final router = GoRouter(
    navigatorKey: routerKey,
    initialLocation: Routes.splash,
    debugLogDiagnostics: true,
    routes: Routes.routes,
  );
  ref.onDispose(router.dispose); // always clean up after yourselves (:

  return router;
}
