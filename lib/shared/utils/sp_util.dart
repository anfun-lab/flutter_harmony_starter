import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// 用来做shared_preferences的存储
class SpUtil {
  static SharedPreferences? _spf;

  static Map? getServerConfig() {
    final data = _spf?.getString("server");
    return (data == null || data.isEmpty) ? null : json.decode(data);
  }

  static Future<void> _beforeInit() async {
    _spf ??= await SharedPreferences.getInstance();
  }

  // 判断是否存在数据
  static Future<bool> hasKey(String key) async {
    Set? keys = await getKeys();
    return keys == null ? false : keys.contains(key);
  }

  static Future<Set<String>?> getKeys() async {
    await _beforeInit();
    return _spf?.getKeys();
  }

  static Future<dynamic> get(String key) async {
    await _beforeInit();
    return _spf?.get(key);
  }

  static Future<String?> getString(String key) async {
    await _beforeInit();
    return _spf?.getString(key);
  }

  static Future<bool?> putString(String key, String value) async {
    await _beforeInit();
    return _spf?.setString(key, value);
  }

  static Future<bool?> putJSON(String key, dynamic value) async {
    await _beforeInit();
    JsonCodec json = const JsonCodec();
    return _spf?.setString(key, json.encode(value));
  }

  static Future<dynamic> getJSON(String key) async {
    await _beforeInit();
    var data = _spf?.getString(key);
    if (data == null) {
      return null;
    }

    return jsonDecode(data);
  }

  static Future<bool?> getBool(String key) async {
    await _beforeInit();
    return _spf?.getBool(key);
  }

  static Future<bool?> putBool(String key, bool value) async {
    await _beforeInit();
    return _spf?.setBool(key, value);
  }

  static Future<int?> getInt(String key) async {
    await _beforeInit();
    return _spf?.getInt(key);
  }

  static Future<bool?> putInt(String key, int value) async {
    await _beforeInit();
    return _spf?.setInt(key, value);
  }

  static Future<double?> getDouble(String key) async {
    await _beforeInit();
    return _spf?.getDouble(key);
  }

  static Future<bool?> putDouble(String key, double value) async {
    await _beforeInit();
    return _spf?.setDouble(key, value);
  }

  static Future<List<String>?> getStringList(String key) async {
    await _beforeInit();
    return _spf?.getStringList(key);
  }

  static Future<bool?> putStringList(String key, List<String> value) async {
    await _beforeInit();
    return _spf?.setStringList(key, value);
  }

  static Future<dynamic> getDynamic(String key) async {
    await _beforeInit();
    return _spf?.get(key);
  }

  static Future<bool?> remove(String key) async {
    await _beforeInit();
    return _spf?.remove(key);
  }

  static Future<bool?> clear() async {
    await _beforeInit();
    return _spf?.clear();
  }
}
