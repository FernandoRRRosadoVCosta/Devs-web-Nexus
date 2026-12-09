import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Espaçamentos e raios padrão.
class AppSpacing {
  AppSpacing._();
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
}

class AppRadius {
  AppRadius._();
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 18.0;
  static const pill = 24.0;
}

/// Estilos de texto.
class AppTextStyles {
  AppTextStyles._();
  static const title = TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.textPrimary);
  static const subtitle = TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary);
  static const body = TextStyle(fontSize: 14, height: 1.5, color: AppColors.textSecondary);
  static const label = TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary);
  static const button = TextStyle(fontSize: 14, fontWeight: FontWeight.w700);
}

/// Tema do app: MaterialApp(theme: AppTheme.light)
class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          error: AppColors.error,
          surface: AppColors.surface,
        ),
        textTheme: const TextTheme(
          headlineMedium: AppTextStyles.title,
          titleMedium: AppTextStyles.subtitle,
          bodyMedium: AppTextStyles.body,
        ),
      );
}
