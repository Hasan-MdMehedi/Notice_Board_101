import 'package:flutter/material.dart';

import 'app_spacing.dart';

/// Brand palette from the design brief.
abstract final class AppColors {
  static const primary = Color(0xFF0891B2); // teal / cyan
  static const primarySoft = Color(0xFFE6F6FA); // light tint for tiles
  static const ink = Color(0xFF0F2530); // dark text / dark background
  static const danger = Color(0xFFE5484D); // errors
}

abstract final class AppTheme {
  static const _spacing = AppSpacing();

  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.primary,
          onPrimary: Colors.white,
          primaryContainer: AppColors.primarySoft,
          onPrimaryContainer: AppColors.ink,
          surface: const Color(0xFFF8FBFC),
          onSurface: AppColors.ink,
          surfaceContainerLowest: Colors.white,
          error: AppColors.danger,
          errorContainer: const Color(0xFFFDE8E8),
        );
    return _base(scheme);
  }

  static ThemeData dark() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: const Color(0xFF38BDD8),
          onPrimary: AppColors.ink,
          primaryContainer: const Color(0xFF123C49),
          onPrimaryContainer: AppColors.primarySoft,
          surface: AppColors.ink,
          onSurface: AppColors.primarySoft,
          surfaceContainerLowest: const Color(0xFF15313D),
          error: AppColors.danger,
          errorContainer: const Color(0xFF4A1F24),
        );
    return _base(scheme);
  }

  static ThemeData _base(ColorScheme scheme) {
    final radius = BorderRadius.circular(_spacing.radius);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      extensions: const [_spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLowest,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: StadiumBorder(side: BorderSide(color: scheme.outline)),
        selectedColor: scheme.primary,
        showCheckmark: false,
        labelStyle: TextStyle(color: scheme.onSurface),
        secondaryLabelStyle: TextStyle(color: scheme.onPrimary),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        contentTextStyle: const TextStyle(color: Colors.white),
        actionTextColor: const Color(0xFF38BDD8),
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(shape: const StadiumBorder()),
      ),
    );
  }
}

/// Short helpers so widgets can write `context.spacing.md`.
extension ThemeContextX on BuildContext {
  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;
}
