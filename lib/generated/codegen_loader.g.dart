// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader{
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String,dynamic> _zh = {
  "hello": "你好",
  "welcome": "欢迎，{name}！",
  "items_count": "{count} 条数据",
  "items_count_plural": "{count, plural, zero{没有数据} one{1 条数据} other{# 条数据}}",
  "settings.title": "设置",
  "settings.language": "语言"
};
static const Map<String,dynamic> _en = {
  "hello": "Hello",
  "welcome": "Welcome, {name}!",
  "items_count": "{count} items",
  "items_count_plural": "{count, plural, zero{No items} one{1 item} other{# items}}",
  "settings.title": "Settings",
  "settings.language": "Language"
};
static const Map<String, Map<String,dynamic>> mapLocales = {"zh": _zh, "en": _en};
}
