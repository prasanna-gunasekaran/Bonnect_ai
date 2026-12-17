import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Builds the centralized Material 3 ThemeData for BConnect AI.
class AppTheme {
  static ThemeData build({
    required Locale locale,
    required bool isGuidedMode,
    required bool reduceMotion,
  }) {
    final bool isTamil = locale.languageCode == 'ta';
    final String primaryFont = isTamil ? 'NotoSansTamil' : 'Inter';
    final List<String> fallbackFonts = isTamil
        ? const ['Inter']
        : const ['NotoSansTamil'];

    final double bodySize = isGuidedMode ? 17.5 : 16.0;
    final double titleSize = isGuidedMode ? 22.0 : 20.0;
    final double headlineSize = isGuidedMode ? 26.0 : 24.0;
    final double buttonHeight = isGuidedMode
        ? AppSpacing.guidedButtonHeight
        : AppSpacing.standardButtonHeight;

    final ColorScheme colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryTeal,
      onPrimary: Colors.white,
      primaryContainer: AppColors.lightTeal,
      onPrimaryContainer: AppColors.darkTeal,
      secondary: AppColors.darkTeal,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.lightTeal,
      onSecondaryContainer: AppColors.darkTeal,
      tertiary: AppColors.successDark,
      onTertiary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      errorContainer: AppColors.errorLight,
      onErrorContainer: AppColors.errorDark,
      surface: AppColors.surface,
      onSurface: AppColors.primaryText,
      onSurfaceVariant: AppColors.secondaryText,
      outline: AppColors.border,
      outlineVariant: AppColors.border,
      surfaceContainerLowest: AppColors.surface,
      surfaceContainerLow: AppColors.background,
      surfaceContainer: AppColors.neutralLight,
      surfaceContainerHigh: AppColors.lightTeal,
    );

    final TextTheme textTheme = TextTheme(
      displaySmall: TextStyle(
        fontFamily: primaryFont,
        fontFamilyFallback: fallbackFonts,
        fontSize: 30,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryText,
        height: 1.25,
      ),
      headlineMedium: TextStyle(
        fontFamily: primaryFont,
        fontFamilyFallback: fallbackFonts,
        fontSize: headlineSize,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryText,
        height: 1.3,
      ),
      titleLarge: TextStyle(
        fontFamily: primaryFont,
        fontFamilyFallback: fallbackFonts,
        fontSize: titleSize,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryText,
        height: 1.35,
      ),
      titleMedium: TextStyle(
        fontFamily: primaryFont,
        fontFamilyFallback: fallbackFonts,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryText,
        height: 1.4,
      ),
      bodyLarge: TextStyle(
        fontFamily: primaryFont,
        fontFamilyFallback: fallbackFonts,
        fontSize: bodySize,
        fontWeight: FontWeight.w400,
        color: AppColors.primaryText,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontFamily: primaryFont,
        fontFamilyFallback: fallbackFonts,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.secondaryText,
        height: 1.5,
      ),
      labelLarge: TextStyle(
        fontFamily: primaryFont,
        fontFamilyFallback: fallbackFonts,
        fontSize: isGuidedMode ? 17 : 16,
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      labelMedium: TextStyle(
        fontFamily: primaryFont,
        fontFamilyFallback: fallbackFonts,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.secondaryText,
        height: 1.3,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: primaryFont,
      textTheme: textTheme,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      pageTransitionsTheme: reduceMotion
          ? const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: _NoAnimationTransitionsBuilder(),
                TargetPlatform.iOS: _NoAnimationTransitionsBuilder(),
                TargetPlatform.windows: _NoAnimationTransitionsBuilder(),
                TargetPlatform.linux: _NoAnimationTransitionsBuilder(),
                TargetPlatform.macOS: _NoAnimationTransitionsBuilder(),
              },
            )
          : const PageTransitionsTheme(),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.primaryText,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        surfaceTintColor: Colors.transparent,
        shape: const Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadii.cardRadius,
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryTeal,
          foregroundColor: Colors.white,
          minimumSize: Size(AppSpacing.minTouchTarget, buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadii.buttonRadius,
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primaryTeal,
          foregroundColor: Colors.white,
          minimumSize: Size(AppSpacing.minTouchTarget, buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadii.buttonRadius,
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.darkTeal,
          minimumSize: Size(AppSpacing.minTouchTarget, buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          side: const BorderSide(color: AppColors.primaryTeal, width: 1.5),
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadii.buttonRadius,
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.darkTeal,
          minimumSize: const Size(
            AppSpacing.minTouchTarget,
            AppSpacing.minTouchTarget,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: textTheme.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(
            AppSpacing.minTouchTarget,
            AppSpacing.minTouchTarget,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadii.buttonRadius,
          borderSide: const BorderSide(color: AppColors.border, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadii.buttonRadius,
          borderSide: const BorderSide(color: AppColors.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadii.buttonRadius,
          borderSide: const BorderSide(
            color: AppColors.primaryTeal,
            width: 2.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadii.buttonRadius,
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppRadii.buttonRadius,
          borderSide: const BorderSide(color: AppColors.error, width: 2.5),
        ),
        labelStyle: textTheme.bodyMedium,
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.secondaryText.withValues(alpha: 0.75),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.lightTeal,
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.darkTeal, size: 26);
          }
          return const IconThemeData(color: AppColors.secondaryText, size: 24);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final bool selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: primaryFont,
            fontFamilyFallback: fallbackFonts,
            fontSize: 13,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.darkTeal : AppColors.secondaryText,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.lightTeal,
        selectedIconTheme: const IconThemeData(
          color: AppColors.darkTeal,
          size: 26,
        ),
        unselectedIconTheme: const IconThemeData(
          color: AppColors.secondaryText,
          size: 24,
        ),
        selectedLabelTextStyle: TextStyle(
          fontFamily: primaryFont,
          fontFamilyFallback: fallbackFonts,
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.darkTeal,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontFamily: primaryFont,
          fontFamilyFallback: fallbackFonts,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.secondaryText,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.lightTeal,
        side: const BorderSide(color: AppColors.border),
        shape: const RoundedRectangleBorder(borderRadius: AppRadii.chipRadius),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.primaryText,
          fontWeight: FontWeight.w500,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.primaryText,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadii.buttonRadius,
        ),
      ),
    );
  }
}

class _NoAnimationTransitionsBuilder extends PageTransitionsBuilder {
  const _NoAnimationTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return child;
  }
}
