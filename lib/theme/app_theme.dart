import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF5A6BFF),
      brightness: Brightness.light,
    );

    return _buildTheme(colorScheme);
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFFA2B2FF),
      brightness: Brightness.dark,
    );

    return _buildTheme(
      colorScheme,
    ).copyWith(
      scaffoldBackgroundColor: const Color(0xFF090D1A),
      // Dark tema için metin renklerini daha açık gri yapıyoruz
      textTheme: GoogleFonts.plusJakartaSansTextTheme().apply(
        bodyColor: Colors.grey[300], // Ana metin rengi açık gri
        displayColor: Colors.grey[200], // Başlık renkleri daha açık
      ).copyWith(
        // Başlıklar için özel renkler
        headlineLarge: GoogleFonts.plusJakartaSans(color: Colors.grey[200]),
        headlineMedium: GoogleFonts.plusJakartaSans(color: Colors.grey[200]),
        headlineSmall: GoogleFonts.plusJakartaSans(color: Colors.grey[200]),
        titleLarge: GoogleFonts.plusJakartaSans(color: Colors.grey[200]),
        titleMedium: GoogleFonts.plusJakartaSans(color: Colors.grey[200]),
        titleSmall: GoogleFonts.plusJakartaSans(color: Colors.grey[300]),
        // Body metinler için
        bodyLarge: GoogleFonts.plusJakartaSans(color: Colors.grey[300]),
        bodyMedium: GoogleFonts.plusJakartaSans(color: Colors.grey[300]),
        bodySmall: GoogleFonts.plusJakartaSans(color: Colors.grey[400]),
        // Label metinler için
        labelLarge: GoogleFonts.plusJakartaSans(color: Colors.grey[300]),
        labelMedium: GoogleFonts.plusJakartaSans(color: Colors.grey[400]),
        labelSmall: GoogleFonts.plusJakartaSans(color: Colors.grey[400]),
      ),
    );
  }

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    final textTheme = GoogleFonts.plusJakartaSansTextTheme();

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
      ),
      iconTheme: IconThemeData(color: colorScheme.primary),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        labelStyle: textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.transparent,
        indicatorColor: colorScheme.secondaryContainer.withValues(alpha: 0.4),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final base = textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
          );
          return states.contains(WidgetState.selected)
              ? base?.copyWith(color: colorScheme.onSecondaryContainer)
              : base?.copyWith(color: colorScheme.onSurfaceVariant);
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          return IconThemeData(
            color: states.contains(WidgetState.selected)
                ? colorScheme.onSecondaryContainer
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: colorScheme.brightness == Brightness.dark 
            ? const Color(0xFF1A1F2E) // Dark tema için daha açık card rengi
            : colorScheme.surface,
      ),
      listTileTheme: ListTileThemeData(
        titleTextStyle: textTheme.titleMedium?.copyWith(
          color: colorScheme.brightness == Brightness.dark 
              ? Colors.grey[200] // Dark tema'da başlıklar açık gri
              : colorScheme.onSurface,
        ),
        subtitleTextStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.brightness == Brightness.dark 
              ? Colors.grey[400] // Dark tema'da alt başlıklar orta gri
              : colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
