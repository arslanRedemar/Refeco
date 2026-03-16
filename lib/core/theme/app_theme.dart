import 'package:flutter/material.dart';

/// 앱 색상 팔레트
///
/// primary   #565264  ── 딥 퍼플-그레이 (가장 어두운 강조색)
/// secondary #706677  ── 미디엄 퍼플-그레이
/// accent    #A6808C  ── 로즈 모브 (포인트)
/// muted     #CCB7AE  ── 웜 베이지 (컨테이너)
/// surface   #D6CFCB  ── 라이트 웜-그레이 (배경)
abstract final class AppColors {
  static const Color primary = Color(0xFF565264);
  static const Color secondary = Color(0xFF706677);
  static const Color accent = Color(0xFFA6808C);
  static const Color muted = Color(0xFFCCB7AE);
  static const Color surface = Color(0xFFD6CFCB);
}

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        // ── Primary ──────────────────────────
        primary: AppColors.primary,
        onPrimary: Color(0xFFFFFFFF),
        primaryContainer: AppColors.surface,      // #D6CFCB
        onPrimaryContainer: AppColors.primary,
        // ── Secondary ────────────────────────
        secondary: AppColors.secondary,
        onSecondary: Color(0xFFFFFFFF),
        secondaryContainer: AppColors.muted,      // #CCB7AE
        onSecondaryContainer: AppColors.primary,
        // ── Tertiary ─────────────────────────
        tertiary: AppColors.accent,               // #A6808C
        onTertiary: Color(0xFFFFFFFF),
        tertiaryContainer: AppColors.surface,     // #D6CFCB
        onTertiaryContainer: AppColors.primary,
        // ── Surface ──────────────────────────
        surface: Color(0xFFFAF8F7),               // 거의 흰색 (컨텐츠 영역)
        onSurface: Color(0xFF1C1A20),
        surfaceContainerLowest: Color(0xFFFFFFFF),
        surfaceContainerLow: Color(0xFFF5F1F0),
        surfaceContainer: AppColors.surface,      // #D6CFCB
        surfaceContainerHigh: AppColors.muted,    // #CCB7AE
        surfaceContainerHighest: AppColors.accent,
        onSurfaceVariant: AppColors.secondary,
        // ── Outline ──────────────────────────
        outline: AppColors.accent,                // #A6808C
        outlineVariant: AppColors.muted,          // #CCB7AE
        // ── Error ────────────────────────────
        error: Color(0xFFBA1A1A),
        onError: Color(0xFFFFFFFF),
        errorContainer: Color(0xFFFFDAD6),
        onErrorContainer: Color(0xFF410002),
        // ── Misc ─────────────────────────────
        shadow: Color(0xFF000000),
        scrim: Color(0xFF000000),
        inverseSurface: AppColors.primary,
        onInverseSurface: Color(0xFFF4EFF4),
        inversePrimary: AppColors.muted,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: AppColors.primary,
        foregroundColor: Color(0xFFFFFFFF),
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 1,
        color: const Color(0xFFFAF8F7),
        surfaceTintColor: AppColors.muted,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.muted, width: 0.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        elevation: 4,
        backgroundColor: const Color(0xFFFAF8F7),
        indicatorColor: AppColors.muted,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            );
          }
          return const TextStyle(
            color: AppColors.secondary,
            fontSize: 12,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.primary);
          }
          return const IconThemeData(color: AppColors.secondary);
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.muted),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.muted),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        filled: true,
        fillColor: const Color(0xFFFAF8F7),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.accent),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.muted,
        labelStyle: const TextStyle(color: AppColors.primary),
        side: const BorderSide(color: AppColors.muted),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.muted,
        thickness: 0.5,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        // ── Primary ──────────────────────────
        primary: AppColors.muted,                 // #CCB7AE (밝은 색이 primary)
        onPrimary: Color(0xFF2E2830),
        primaryContainer: Color(0xFF3D3544),
        onPrimaryContainer: AppColors.muted,
        // ── Secondary ────────────────────────
        secondary: AppColors.surface,             // #D6CFCB
        onSecondary: Color(0xFF352E35),
        secondaryContainer: Color(0xFF4C4250),
        onSecondaryContainer: AppColors.surface,
        // ── Tertiary ─────────────────────────
        tertiary: AppColors.accent,               // #A6808C 유지
        onTertiary: Color(0xFF221018),
        tertiaryContainer: Color(0xFF3B2128),
        onTertiaryContainer: AppColors.muted,
        // ── Surface ──────────────────────────
        surface: Color(0xFF141218),
        onSurface: Color(0xFFE8E1E6),
        surfaceContainerLowest: Color(0xFF0F0D13),
        surfaceContainerLow: Color(0xFF1C1A20),
        surfaceContainer: Color(0xFF201E24),
        surfaceContainerHigh: Color(0xFF2B282F),
        surfaceContainerHighest: Color(0xFF35323A),
        onSurfaceVariant: AppColors.surface,      // #D6CFCB (다크에서 가독성)
        // ── Outline ──────────────────────────
        outline: AppColors.secondary,             // #706677
        outlineVariant: Color(0xFF49454F),
        // ── Error ────────────────────────────
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        errorContainer: Color(0xFF93000A),
        onErrorContainer: Color(0xFFFFDAD6),
        // ── Misc ─────────────────────────────
        shadow: Color(0xFF000000),
        scrim: Color(0xFF000000),
        inverseSurface: Color(0xFFE8E1E6),
        onInverseSurface: Color(0xFF313033),
        inversePrimary: AppColors.primary,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: Color(0xFF1C1A20),
        foregroundColor: AppColors.muted,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 1,
        color: const Color(0xFF201E24),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0xFF3D3544), width: 0.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        elevation: 4,
        backgroundColor: const Color(0xFF1C1A20),
        indicatorColor: const Color(0xFF3D3544),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: AppColors.muted,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            );
          }
          return const TextStyle(
            color: AppColors.secondary,
            fontSize: 12,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.muted);
          }
          return const IconThemeData(color: AppColors.secondary);
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF49454F)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF49454F)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.muted, width: 2),
        ),
        filled: true,
        fillColor: const Color(0xFF201E24),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.muted,
          foregroundColor: const Color(0xFF2E2830),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.muted,
          side: const BorderSide(color: AppColors.accent),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFF2B282F),
        selectedColor: const Color(0xFF3D3544),
        labelStyle: const TextStyle(color: AppColors.surface),
        side: const BorderSide(color: Color(0xFF49454F)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFF3D3544),
        thickness: 0.5,
      ),
    );
  }
}
