import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

class CommonUtils {
  static void openUrl(String url) {
    launchUrl(Uri.parse(url));
  }
}

class StringUtil {
  static bool isEmpty(String? str) {
    return str == null || str.isEmpty;
  }

  static String isEmptyWithDefault(String? str, String defaultStr) {
    return isEmpty(str) ? defaultStr : str!;
  }
}

class UuidUtil {
  static final Uuid _uuid = Uuid();

  static String v4() {
    return _uuid.v4();
  }
}
