import 'package:flutter_harmony_starter/features/home/screens/home_page.dart';
import 'package:flutter_harmony_starter/features/user/screens/about_page.dart';
import 'package:flutter_harmony_starter/shared/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class RootShell extends ConsumerWidget {
  const RootShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return PersistentTabView(
      // 如果需要需要滑动切换页面，可以删除以下属性
      screenTransitionAnimation: ScreenTransitionAnimation.none(),
      tabs: [
        PersistentTabConfig(
          screen: const HomePage(),
          item: ItemConfig(
            title: "首页",
            icon: const Icon(Icons.home),
          ),
        ),
        PersistentTabConfig(
          screen: const AboutPage(),
          item: ItemConfig(
            title: "关于",
            icon: const Icon(Icons.info),
          ),
        ),
      ],
      navBarBuilder: (config) => Style1BottomNavBar(
        navBarConfig: config,
        navBarDecoration: NavBarDecoration(
          color: isDarkMode ? Colors.grey[900]! : Colors.white,
        ),
      ),
    );
  }
}
