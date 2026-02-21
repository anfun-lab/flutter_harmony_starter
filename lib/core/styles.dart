import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Styles extends ThemeExtension<Styles> {
  // 颜色属性
  final Color colorPrimary;
  final Color colorSecondary;
  final Color colorTertiary;

  final Color colorTextPrimary;
  final Color colorTextSecondary;
  final Color colorTextTertiary;

  final Color colorBackground;
  final Color colorBackgroundSecondary;
  final Color colorBackgroundTertiary;

  final Color colorBorder;
  final Color colorBorderSecondary;
  final Color colorBorderTertiary;

  final Color colorSuccess;
  final Color colorWarning;
  final Color colorError;

  // 构造函数
  const Styles({
    required this.colorPrimary,
    required this.colorSecondary,
    required this.colorTertiary,
    required this.colorTextPrimary,
    required this.colorTextSecondary,
    required this.colorTextTertiary,
    required this.colorBackground,
    required this.colorBackgroundSecondary,
    required this.colorBackgroundTertiary,
    required this.colorBorder,
    required this.colorBorderSecondary,
    required this.colorBorderTertiary,
    required this.colorSuccess,
    required this.colorWarning,
    required this.colorError,
  });

  // 默认工厂方法
  factory Styles.defaultTheme() {
    return const Styles(
      colorPrimary: Color(0xff3D5CFF),
      colorSecondary: Color(0xff6C7CE7),
      colorTertiary: Color(0xff9BB5FF),
      colorTextPrimary: Color(0xff1A1A1A),
      colorTextSecondary: Color(0xff666666),
      colorTextTertiary: Color(0xff999999),
      colorBackground: Color(0xffFFFFFF),
      colorBackgroundSecondary: Color(0xffF8F9FA),
      colorBackgroundTertiary: Color(0xffF1F3F4),
      colorBorder: Color(0xffE0E0E0),
      colorBorderSecondary: Color(0xffF0F0F0),
      colorBorderTertiary: Color(0xffF8F8F8),
      colorSuccess: Color(0xff4CAF50),
      colorWarning: Color(0xffFF9800),
      colorError: Color(0xffF44336),
    );
  }

  // 深色主题工厂方法
  factory Styles.darkTheme() {
    return const Styles(
      colorPrimary: Color(0xff3D5CFF),
      colorSecondary: Color(0xff6C7CE7),
      colorTertiary: Color(0xff9BB5FF),
      colorTextPrimary: Color(0xffFFFFFF),
      colorTextSecondary: Color(0xffB3B3B3),
      colorTextTertiary: Color(0xff808080),
      colorBackground: Color(0xff121212),
      colorBackgroundSecondary: Color(0xff1E1E1E),
      colorBackgroundTertiary: Color(0xff2A2A2A),
      colorBorder: Color(0xff333333),
      colorBorderSecondary: Color(0xff2A2A2A),
      colorBorderTertiary: Color(0xff1E1E1E),
      colorSuccess: Color(0xff4CAF50),
      colorWarning: Color(0xffFF9800),
      colorError: Color(0xffF44336),
    );
  }

  // 自定义主题工厂方法
  factory Styles.custom({
    Color? primaryColor,
    Color? backgroundColor,
    Color? textColor,
    Color? successColor,
    Color? warningColor,
    Color? errorColor,
  }) {
    final primary = primaryColor ?? const Color(0xff3D5CFF);
    final background = backgroundColor ?? const Color(0xffFFFFFF);
    final text = textColor ?? const Color(0xff1A1A1A);
    final success = successColor ?? const Color(0xff4CAF50);
    final warning = warningColor ?? const Color(0xffFF9800);
    final error = errorColor ?? const Color(0xffF44336);

    return Styles(
      colorPrimary: primary,
      colorSecondary: Color.lerp(primary, Colors.white, 0.2) ?? primary,
      colorTertiary: Color.lerp(primary, Colors.white, 0.4) ?? primary,
      colorTextPrimary: text,
      colorTextSecondary: Color.lerp(text, Colors.grey, 0.3) ?? text,
      colorTextTertiary: Color.lerp(text, Colors.grey, 0.5) ?? text,
      colorBackground: background,
      colorBackgroundSecondary:
          Color.lerp(background, Colors.grey.shade100, 0.5) ?? background,
      colorBackgroundTertiary:
          Color.lerp(background, Colors.grey.shade200, 0.3) ?? background,
      colorBorder: Colors.grey.shade300,
      colorBorderSecondary: Colors.grey.shade200,
      colorBorderTertiary: Colors.grey.shade100,
      colorSuccess: success,
      colorWarning: warning,
      colorError: error,
    );
  }

  // TextStyle getter 方法
  TextStyle get textStylePrimary => TextStyle(
    color: colorTextPrimary,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightNormal,
  );

  TextStyle get textStyleSecondary => TextStyle(
    color: colorTextSecondary,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightNormal,
  );

  TextStyle get textStyleTertiary => TextStyle(
    color: colorTextTertiary,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightNormal,
  );

  // 不同大小的文本样式
  TextStyle get textStyleSmall => TextStyle(
    color: colorTextPrimary,
    fontSize: Sizes.textSizeSm,
    fontWeight: Sizes.fontWeightNormal,
  );

  TextStyle get textStyleMedium => TextStyle(
    color: colorTextPrimary,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightNormal,
  );

  TextStyle get textStyleLarge => TextStyle(
    color: colorTextPrimary,
    fontSize: Sizes.textSizeLg,
    fontWeight: Sizes.fontWeightNormal,
  );

  // 不同字重的文本样式
  TextStyle get textStyleBold => TextStyle(
    color: colorTextPrimary,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightSemibold,
  );

  TextStyle get textStyleMediumWeight => TextStyle(
    color: colorTextPrimary,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightMedium,
  );

  // 特殊用途的文本样式
  TextStyle get textStyleButton => TextStyle(
    color: Colors.white,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightMedium,
  );

  TextStyle get textStyleError => TextStyle(
    color: colorError,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightNormal,
  );

  TextStyle get textStyleSuccess => TextStyle(
    color: colorSuccess,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightNormal,
  );

  TextStyle get textStyleWarning => TextStyle(
    color: colorWarning,
    fontSize: Sizes.textSizeMd,
    fontWeight: Sizes.fontWeightNormal,
  );

  // Padding getter 方法
  EdgeInsets get paddingXs => const EdgeInsets.all(4);
  EdgeInsets get paddingSm => const EdgeInsets.all(8);
  EdgeInsets get paddingMd => const EdgeInsets.all(12);
  EdgeInsets get paddingLg => const EdgeInsets.all(16);
  EdgeInsets get paddingXl => const EdgeInsets.all(20);
  EdgeInsets get paddingXxl => const EdgeInsets.all(24);

  // 水平和垂直 Padding
  EdgeInsets get paddingHorizontalSm =>
      const EdgeInsets.symmetric(horizontal: 8);
  EdgeInsets get paddingHorizontalMd =>
      const EdgeInsets.symmetric(horizontal: 12);
  EdgeInsets get paddingHorizontalLg =>
      const EdgeInsets.symmetric(horizontal: 16);
  EdgeInsets get paddingHorizontalXl =>
      const EdgeInsets.symmetric(horizontal: 20);

  EdgeInsets get paddingVerticalSm => const EdgeInsets.symmetric(vertical: 8);
  EdgeInsets get paddingVerticalMd => const EdgeInsets.symmetric(vertical: 12);
  EdgeInsets get paddingVerticalLg => const EdgeInsets.symmetric(vertical: 16);
  EdgeInsets get paddingVerticalXl => const EdgeInsets.symmetric(vertical: 20);

  // 页面级别的 Padding
  EdgeInsets get paddingPage => const EdgeInsets.all(16);
  EdgeInsets get paddingCard => const EdgeInsets.all(12);
  EdgeInsets get paddingButton =>
      const EdgeInsets.symmetric(horizontal: 16, vertical: 8);

  // BorderRadius getter 方法
  BorderRadius get borderRadiusXs => BorderRadius.circular(2);
  BorderRadius get borderRadiusSm => BorderRadius.circular(4);
  BorderRadius get borderRadiusMd => BorderRadius.circular(8);
  BorderRadius get borderRadiusLg => BorderRadius.circular(12);
  BorderRadius get borderRadiusXl => BorderRadius.circular(16);
  BorderRadius get borderRadiusXxl => BorderRadius.circular(20);
  BorderRadius get borderRadiusRound => BorderRadius.circular(999);

  // BoxDecoration getter 方法
  BoxDecoration get decorationCard => BoxDecoration(
    color: colorBackground,
    borderRadius: borderRadiusMd,
    border: Border.all(color: colorBorder, width: 1),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.05),
        blurRadius: 4,
        offset: const Offset(0, 2),
      ),
    ],
  );

  BoxDecoration get decorationButton => BoxDecoration(
    color: colorPrimary,
    borderRadius: borderRadiusMd,
    boxShadow: [
      BoxShadow(
        color: colorPrimary.withValues(alpha: 0.3),
        blurRadius: 8,
        offset: const Offset(0, 4),
      ),
    ],
  );

  BoxDecoration get decorationInput => BoxDecoration(
    color: colorBackground,
    borderRadius: borderRadiusSm,
    border: Border.all(color: colorBorder, width: 1),
  );

  BoxDecoration get decorationInputFocused => BoxDecoration(
    color: colorBackground,
    borderRadius: borderRadiusSm,
    border: Border.all(color: colorPrimary, width: 2),
  );

  BoxDecoration get decorationError => BoxDecoration(
    color: colorError.withValues(alpha: 0.1),
    borderRadius: borderRadiusSm,
    border: Border.all(color: colorError, width: 1),
  );

  BoxDecoration get decorationSuccess => BoxDecoration(
    color: colorSuccess.withValues(alpha: 0.1),
    borderRadius: borderRadiusSm,
    border: Border.all(color: colorSuccess, width: 1),
  );

  // 阴影效果
  List<BoxShadow> get shadowSm => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.05),
      blurRadius: 2,
      offset: const Offset(0, 1),
    ),
  ];

  List<BoxShadow> get shadowMd => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.1),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];

  List<BoxShadow> get shadowLg => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.15),
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];

  List<BoxShadow> get shadowXl => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.2),
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];

  @override
  ThemeExtension<Styles> copyWith({
    Color? colorPrimary,
    Color? colorSecondary,
    Color? colorTertiary,
    Color? colorTextPrimary,
    Color? colorTextSecondary,
    Color? colorTextTertiary,
    Color? colorBackground,
    Color? colorBackgroundSecondary,
    Color? colorBackgroundTertiary,
    Color? colorBorder,
    Color? colorBorderSecondary,
    Color? colorBorderTertiary,
    Color? colorSuccess,
    Color? colorWarning,
    Color? colorError,
  }) {
    return Styles(
      colorPrimary: colorPrimary ?? this.colorPrimary,
      colorSecondary: colorSecondary ?? this.colorSecondary,
      colorTertiary: colorTertiary ?? this.colorTertiary,
      colorTextPrimary: colorTextPrimary ?? this.colorTextPrimary,
      colorTextSecondary: colorTextSecondary ?? this.colorTextSecondary,
      colorTextTertiary: colorTextTertiary ?? this.colorTextTertiary,
      colorBackground: colorBackground ?? this.colorBackground,
      colorBackgroundSecondary:
          colorBackgroundSecondary ?? this.colorBackgroundSecondary,
      colorBackgroundTertiary:
          colorBackgroundTertiary ?? this.colorBackgroundTertiary,
      colorBorder: colorBorder ?? this.colorBorder,
      colorBorderSecondary: colorBorderSecondary ?? this.colorBorderSecondary,
      colorBorderTertiary: colorBorderTertiary ?? this.colorBorderTertiary,
      colorSuccess: colorSuccess ?? this.colorSuccess,
      colorWarning: colorWarning ?? this.colorWarning,
      colorError: colorError ?? this.colorError,
    );
  }

  @override
  ThemeExtension<Styles> lerp(
    covariant ThemeExtension<Styles>? other,
    double t,
  ) {
    if (other is! Styles) {
      return this;
    }

    return Styles(
      colorPrimary:
          Color.lerp(colorPrimary, other.colorPrimary, t) ?? colorPrimary,
      colorSecondary:
          Color.lerp(colorSecondary, other.colorSecondary, t) ?? colorSecondary,
      colorTertiary:
          Color.lerp(colorTertiary, other.colorTertiary, t) ?? colorTertiary,
      colorTextPrimary:
          Color.lerp(colorTextPrimary, other.colorTextPrimary, t) ??
          colorTextPrimary,
      colorTextSecondary:
          Color.lerp(colorTextSecondary, other.colorTextSecondary, t) ??
          colorTextSecondary,
      colorTextTertiary:
          Color.lerp(colorTextTertiary, other.colorTextTertiary, t) ??
          colorTextTertiary,
      colorBackground:
          Color.lerp(colorBackground, other.colorBackground, t) ??
          colorBackground,
      colorBackgroundSecondary:
          Color.lerp(
            colorBackgroundSecondary,
            other.colorBackgroundSecondary,
            t,
          ) ??
          colorBackgroundSecondary,
      colorBackgroundTertiary:
          Color.lerp(
            colorBackgroundTertiary,
            other.colorBackgroundTertiary,
            t,
          ) ??
          colorBackgroundTertiary,
      colorBorder: Color.lerp(colorBorder, other.colorBorder, t) ?? colorBorder,
      colorBorderSecondary:
          Color.lerp(colorBorderSecondary, other.colorBorderSecondary, t) ??
          colorBorderSecondary,
      colorBorderTertiary:
          Color.lerp(colorBorderTertiary, other.colorBorderTertiary, t) ??
          colorBorderTertiary,
      colorSuccess:
          Color.lerp(colorSuccess, other.colorSuccess, t) ?? colorSuccess,
      colorWarning:
          Color.lerp(colorWarning, other.colorWarning, t) ?? colorWarning,
      colorError: Color.lerp(colorError, other.colorError, t) ?? colorError,
    );
  }

  static Styles of(BuildContext context) {
    return Theme.of(context).extension<Styles>()!;
  }
}

class Sizes {
  // 文本大小常量
  static double textSizeSm = 12.sp;
  static double textSizeMd = 14.sp;
  static double textSizeLg = 16.sp;

  // 字重常量
  static const FontWeight fontWeightNormal = FontWeight.normal;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightSemibold = FontWeight.w600;
}
