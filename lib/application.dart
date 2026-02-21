import 'package:flutter/material.dart';
import 'package:flutter_harmony_starter/shared/utils/sp_util.dart';

import 'core/config/config.dart';
import 'core/router/routes.dart';

enum ENV {
  // ignore: constant_identifier_names
  PRODUCTION,
  // ignore: constant_identifier_names
  DEV,
}

class Application {
  /// 通过Application设计环境变量
  static ENV env = ENV.DEV;

  static late ThemeData theme;
  static double screenWidth = 0;
  static double screenHeight = 0;
  static double statusBarHeight = 0;
  static double bottomBarHeight = 0;
  static String rootPage = Routes.splash;

  static int get logLevel {
    String? level;
    var server = SpUtil.getServerConfig();
    if (null != server) {
      level = server['logLevel'];
    }
    return level == null ? 1 : int.parse(level);
  }

  /// 所有获取配置的唯一入口
  static CommonConfig get config {
    if (Application.env == ENV.DEV) {
      return CommonConfig(
        baseUrl: 'https://api.yourdomain.com/',
      );
    }
    return CommonConfig(
      baseUrl: 'https://api.yourdomain.com/',
    );
  }
}
