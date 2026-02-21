import 'package:flutter_harmony_starter/shared/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AboutPage extends ConsumerWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('关于'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('应用名称'),
            subtitle: Text('Flutter Starter'),
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('版本'),
            subtitle: Text('1.0.0'),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('深色模式'),
            subtitle: const Text('开启后使用暗色主题'),
            value: isDarkMode,
            onChanged: (value) {
              ref.read(themeModeProvider.notifier).setDarkMode(value);
            },
          ),
        ],
      ),
    );
  }
}
