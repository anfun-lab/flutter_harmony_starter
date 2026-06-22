import 'dart:io';

/// 平台工具类
class PlatformUtils {
  PlatformUtils._();

  // ───────────── 基础判断 ─────────────

  static bool get isAndroid => Platform.operatingSystem == 'android';
  static bool get isIOS => Platform.operatingSystem == 'ios';
  static bool get isWindows => Platform.operatingSystem == 'windows';
  static bool get isMacOS => Platform.operatingSystem == 'macos';
  static bool get isLinux => Platform.operatingSystem == 'linux';
  static bool get isFuchsia => Platform.operatingSystem == 'fuchsia';
  static bool get isOhos => Platform.operatingSystem == 'ohos';

  // ───────────── 分组判断 ─────────────

  /// 移动端（Android / iOS / OHOS）
  static bool get isMobile => isAndroid || isIOS || isOhos;

  /// 桌面端（Windows / macOS / Linux）
  static bool get isDesktop => isWindows || isMacOS || isLinux;

  /// Apple 系（iOS / macOS）
  static bool get isApple => isIOS || isMacOS;

  // ───────────── 当前平台名称 ─────────────

  /// 返回平台原始字符串，如 "android" / "ios" / "windows" ...
  static String get name => Platform.operatingSystem;

  /// 返回可读的平台名称
  static String get displayName {
    switch (Platform.operatingSystem) {
      case 'android':
        return 'Android';
      case 'ios':
        return 'iOS';
      case 'windows':
        return 'Windows';
      case 'macos':
        return 'macOS';
      case 'linux':
        return 'Linux';
      case 'fuchsia':
        return 'Fuchsia';
      case 'ohos':
        return 'Harmony';
      default:
        return 'Unknown (${Platform.operatingSystem})';
    }
  }

  // ───────────── 按平台返回不同值 ─────────────

  /// 根据平台选择对应的值，未匹配时返回 [fallback]
  static T select<T>({
    T? android,
    T? ios,
    T? windows,
    T? macos,
    T? linux,
    T? fuchsia,
    T? ohos,
    required T fallback,
  }) {
    switch (Platform.operatingSystem) {
      case 'android':
        return android ?? fallback;
      case 'ios':
        return ios ?? fallback;
      case 'windows':
        return windows ?? fallback;
      case 'macos':
        return macos ?? fallback;
      case 'linux':
        return linux ?? fallback;
      case 'fuchsia':
        return fuchsia ?? fallback;
      case 'ohos':
        return ohos ?? fallback;
      default:
        return fallback;
    }
  }

  // ───────────── 执行平台专属逻辑 ─────────────

  /// 仅在指定平台上执行回调
  static void runOn({
    VoidCallback? android,
    VoidCallback? ios,
    VoidCallback? windows,
    VoidCallback? macos,
    VoidCallback? linux,
    VoidCallback? fuchsia,
    VoidCallback? mobile, // android || ios
    VoidCallback? desktop, // windows || macos || linux
    VoidCallback? ohos, // ohos
  }) {
    switch (Platform.operatingSystem) {
      case 'android':
        (android ?? mobile)?.call();
        break;
      case 'ios':
        (ios ?? mobile)?.call();
        break;
      case 'windows':
        (windows ?? desktop)?.call();
        break;
      case 'macos':
        (macos ?? desktop)?.call();
        break;
      case 'linux':
        (linux ?? desktop)?.call();
        break;
      case 'fuchsia':
        fuchsia?.call();
        break;
      case "ohos":
        ohos?.call();
        break;
    }
  }
}

typedef VoidCallback = void Function();
