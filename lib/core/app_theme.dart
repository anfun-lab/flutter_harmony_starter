import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_transitions/go_transitions.dart';
import 'package:flutter_harmony_starter/core/styles.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppTheme {
  static ThemeData get lightTheme => _buildTheme(Brightness.light);
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final primaryColor = const Color(0xff3D5CFF);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor:
          isDark ? const Color(0xff121212) : const Color(0xffe9ebef),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      splashFactory: NoSplash.splashFactory,
      hoverColor: Colors.transparent,
      bottomAppBarTheme: BottomAppBarThemeData(
        color: isDark ? const Color(0xff1E1E1E) : const Color(0xffF2F7FE),
      ),
      tabBarTheme: const TabBarThemeData(
        dividerColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        dividerHeight: 0,
      ),
      dividerTheme: DividerThemeData(
        color: isDark
            ? const Color.fromARGB(255, 51, 51, 51)
            : const Color.fromARGB(255, 243, 243, 243),
        thickness: 0.5,
        space: 0.5,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor:
            isDark ? const Color(0xff1E1E1E) : const Color(0xffF2F7FE),
        unselectedItemColor: colorScheme.onSurfaceVariant,
        selectedItemColor: colorScheme.primary,
        elevation: 0,
      ),
      buttonTheme: const ButtonThemeData(
        minWidth: 0,
        height: 0,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        focusColor: Colors.transparent,
        buttonColor: Colors.transparent,
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(Size.zero),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          splashFactory: NoSplash.splashFactory,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(Size.zero),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(Size.zero),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorScheme.primary.withValues(alpha: 0.5);
            }
            if (states.contains(WidgetState.pressed)) {
              return colorScheme.primary.withValues(alpha: 0.8);
            }
            return colorScheme.primary;
          }),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      appBarTheme: AppBarTheme(
        shadowColor: isDark
            ? Colors.black.withValues(alpha: 0.2)
            : const Color.fromARGB(45, 247, 247, 247),
        backgroundColor: isDark ? const Color(0xff1E1E1E) : Colors.white,
        centerTitle: true,
        toolbarHeight: 50.0,
        systemOverlayStyle:
            (isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
                .copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor:
              isDark ? const Color(0xff121212) : Colors.white,
        ),
        titleTextStyle: TextStyle(
          color: isDark ? Colors.white : Colors.black,
        ),
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: GoTransitions.fadeUpwards,
          TargetPlatform.iOS: GoTransitions.cupertino,
          TargetPlatform.macOS: GoTransitions.cupertino,
        },
      ),
      iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
      extensions: [
        SkeletonizerConfigData(
          effect: ShimmerEffect(
            baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
            highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
            duration: Duration(seconds: 1),
          ),
        ),
        isDark ? Styles.darkTheme() : Styles.defaultTheme(),
      ],
    );
  }
}

final lightTheme = AppTheme.lightTheme;
final darkTheme = AppTheme.darkTheme;
