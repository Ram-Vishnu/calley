import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color primary;
  final Color primaryDark;
  final Color primaryContainer;
  final Color navy;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color outline;
  final Color textPrimary;
  final Color textSecondary;
  final Color success;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;
  final Color purple;
  final Color purpleContainer;
  final Color error;

  const AppColors({
    required this.primary,
    required this.primaryDark,
    required this.primaryContainer,
    required this.navy,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.outline,
    required this.textPrimary,
    required this.textSecondary,
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
    required this.purple,
    required this.purpleContainer,
    required this.error,
  });

  static const light = AppColors(
    primary: Color(0xFF2563EB),
    primaryDark: Color(0xFF1D4ED8),
    primaryContainer: Color(0xFFE8EEFF),
    navy: Color(0xFF1E2A4A),
    background: Color(0xFFF3F6FD),
    surface: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFF1F5F9),
    outline: Color(0xFFD6DCE8),
    textPrimary: Color(0xFF111827),
    textSecondary: Color(0xFF6B7280),
    success: Color(0xFF22C55E),
    successContainer: Color(0xFFE3F6E8),
    warning: Color(0xFFF59E0B),
    warningContainer: Color(0xFFFFF1DC),
    purple: Color(0xFF8B5CF6),
    purpleContainer: Color(0xFFEFE9FF),
    error: Color(0xFFEF4444),
  );

  static const dark = AppColors(
    primary: Color(0xFF3B82F6),
    primaryDark: Color(0xFF1D4ED8),
    primaryContainer: Color(0xFF1E2F57),
    navy: Color(0xFF0F172A),
    background: Color(0xFF0B1020),
    surface: Color(0xFF151B2E),
    surfaceVariant: Color(0xFF1C2440),
    outline: Color(0xFF2B3556),
    textPrimary: Color(0xFFF3F4F6),
    textSecondary: Color(0xFF9CA3AF),
    success: Color(0xFF34D399),
    successContainer: Color(0xFF12362A),
    warning: Color(0xFFFBBF24),
    warningContainer: Color(0xFF3A2A0F),
    purple: Color(0xFFA78BFA),
    purpleContainer: Color(0xFF2A2148),
    error: Color(0xFFF87171),
  );

  @override
  AppColors copyWith({
    Color? primary,
    Color? primaryDark,
    Color? primaryContainer,
    Color? navy,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? outline,
    Color? textPrimary,
    Color? textSecondary,
    Color? success,
    Color? successContainer,
    Color? warning,
    Color? warningContainer,
    Color? purple,
    Color? purpleContainer,
    Color? error,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      navy: navy ?? this.navy,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      outline: outline ?? this.outline,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      purple: purple ?? this.purple,
      purpleContainer: purpleContainer ?? this.purpleContainer,
      error: error ?? this.error,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primaryContainer: Color.lerp(primaryContainer, other.primaryContainer, t)!,
      navy: Color.lerp(navy, other.navy, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      success: Color.lerp(success, other.success, t)!,
      successContainer: Color.lerp(successContainer, other.successContainer, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(warningContainer, other.warningContainer, t)!,
      purple: Color.lerp(purple, other.purple, t)!,
      purpleContainer: Color.lerp(purpleContainer, other.purpleContainer, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}

extension AppColorsExtension on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>() ?? AppColors.light;
}
