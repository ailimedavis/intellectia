import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/app_colors.dart';

class AppTheme {
  ThemeData getThemeData() {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: "Nunito",
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.textGold),
      listTileTheme: const ListTileThemeData(
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.textBlack,
          fontSize: 18,
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        contentTextStyle: TextStyle(fontWeight: FontWeight.w700),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          textStyle: WidgetStateProperty.all(
            const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          textStyle: WidgetStateProperty.all(
            const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
