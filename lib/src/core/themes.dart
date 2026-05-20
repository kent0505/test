import 'package:flutter/material.dart';

import 'constants.dart';

final class MyColors extends ThemeExtension<MyColors> {
  const MyColors({
    required this.bg,
    required this.primary,
    required this.tertiary1,
    required this.tertiary2,
    required this.tertiary3,
    required this.text,
    required this.text2,
  });

  final Color bg;
  final Color primary;
  final Color tertiary1;
  final Color tertiary2;
  final Color tertiary3;
  final Color text;
  final Color text2;

  @override
  MyColors copyWith({
    Color? bg,
    Color? primary,
    Color? tertiary1,
    Color? tertiary2,
    Color? tertiary3,
    Color? text,
    Color? text2,
  }) {
    return MyColors(
      bg: bg ?? this.bg,
      primary: primary ?? this.primary,
      tertiary1: tertiary1 ?? this.tertiary1,
      tertiary2: tertiary2 ?? this.tertiary2,
      tertiary3: tertiary3 ?? this.tertiary3,
      text: text ?? this.text,
      text2: text2 ?? this.text2,
    );
  }

  @override
  MyColors lerp(ThemeExtension<MyColors>? other, double t) {
    if (other is! MyColors) return this;
    return MyColors(
      bg: Color.lerp(bg, other.bg, t) ?? bg,
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      tertiary1: Color.lerp(tertiary1, other.tertiary1, t) ?? tertiary1,
      tertiary2: Color.lerp(tertiary2, other.tertiary2, t) ?? tertiary2,
      tertiary3: Color.lerp(tertiary3, other.tertiary3, t) ?? tertiary3,
      text: Color.lerp(text, other.text, t) ?? text,
      text2: Color.lerp(text2, other.text2, t) ?? text2,
    );
  }
}

enum MyTheme {
  light(
    brightness: Brightness.light,
    colors: MyColors(
      bg: Color(0xffFCF8F8),
      primary: Color(0xff647FBC),
      tertiary1: Color(0xffFCF8F8), // dialog color
      tertiary2: Color(0xff647FBC), // selected cell color
      tertiary3: Color(0xffFF3737), // error
      text: Color(0xff1B211A),
      text2: Color(0xff888888),
    ),
  ),

  dark(
    brightness: Brightness.dark,
    colors: MyColors(
      bg: Color(0xff222831),
      primary: Color(0xff76ABAE),
      tertiary1: Color(0xff393E46),
      tertiary2: Color(0xff6B728E),
      tertiary3: Color(0xffFF3737),
      text: Color(0xff6B728E),
      text2: Color(0xff888888),
    ),
  );

  const MyTheme({
    required this.brightness,
    required this.colors,
  });

  final Brightness brightness;
  final MyColors colors;

  String title(BuildContext context) {
    final l = context.l10n;

    return switch (this) {
      MyTheme.light => l.themeLight,
      MyTheme.dark => l.themeDark,
    };
  }
}

class Themes {
  Themes({required this.mode});

  final MyTheme mode;

  MyColors get colors => mode.colors;

  Brightness get brightness => mode.brightness;

  ThemeData get theme {
    return ThemeData(
      useMaterial3: false,
      fontFamily: AppFonts.main,
      brightness: brightness,
      scaffoldBackgroundColor: colors.bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.primary,
        brightness: brightness,
        surface: colors.bg, // bg color when push
      ),

      // DIALOG
      dialogTheme: DialogThemeData(
        backgroundColor: colors.tertiary1,
        insetPadding: EdgeInsets.zero,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),

      // DIVIDER
      dividerTheme: DividerThemeData(
        color: colors.text,
        thickness: 1,
        indent: 44,
        endIndent: 44,
      ),

      // BOTTOM SHEET
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.tertiary1,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.vertical(
            top: Radius.circular(16),
          ),
        ),
      ),

      // TEXTFIELD
      // textSelectionTheme: TextSelectionThemeData(
      //   cursorColor: colors.accent,
      //   selectionColor: colors.accent,
      //   selectionHandleColor: colors.accent,
      // ),
      // inputDecorationTheme: InputDecorationTheme(
      //   filled: true,
      //   fillColor: colors.tertiary2,
      //   contentPadding: const EdgeInsets.symmetric(
      //     vertical: 16,
      //     horizontal: 16,
      //   ),
      //   hintStyle: TextStyle(
      //     color: colors.text,
      //     fontSize: 16,
      //     fontFamily: AppFonts.main,
      //   ),
      //   focusedBorder: OutlineInputBorder(
      //     borderRadius: BorderRadius.circular(12),
      //     borderSide: const BorderSide(color: Colors.transparent),
      //   ),
      //   enabledBorder: OutlineInputBorder(
      //     borderRadius: BorderRadius.circular(12),
      //     borderSide: const BorderSide(color: Colors.transparent),
      //   ),
      //   errorBorder: OutlineInputBorder(
      //     borderRadius: BorderRadius.circular(12),
      //     borderSide: const BorderSide(color: Colors.transparent),
      //   ),
      // ),
      extensions: [colors],
    );
  }
}
