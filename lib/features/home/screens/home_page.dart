import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Starter')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('这里是首页，你可以在此放置核心业务入口和关键数据概览。'),
        ],
      ),
    );
  }
}
