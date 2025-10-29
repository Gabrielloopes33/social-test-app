import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// SOCIAL TEST App Theme System
/// Paleta de cores baseada em azuis, brancos e cinzas para uma interface moderna e profissional
class SocialTestTheme {
  // === PALETA DE CORES PRINCIPAIS ===
  
  /// Azul primário - cor principal da marca
  static const Color primaryBlue = Color(0xFF1E88E5);
  
  /// Azul escuro para textos e elementos importantes
  static const Color darkBlue = Color(0xFF0D47A1);
  
  /// Azul claro para backgrounds e destaques sutis
  static const Color lightBlue = Color(0xFFE3F2FD);
  
  /// Azul acentuado para botões e call-to-actions
  static const Color accentBlue = Color(0xFF2196F3);
  
  /// Branco puro para backgrounds principais
  static const Color pureWhite = Color(0xFFFFFFFF);
  
  /// Cinza claro para backgrounds secundários
  static const Color lightGray = Color(0xFFF8F9FA);
  
  /// Cinza médio para textos secundários
  static const Color mediumGray = Color(0xFF6C757D);
  
  /// Cinza escuro para textos principais
  static const Color darkGray = Color(0xFF343A40);
  
  /// Verde para indicadores de sucesso/online
  static const Color successGreen = Color(0xFF4CAF50);
  
  /// Amarelo para badges "new" e destaques
  static const Color accentYellow = Color(0xFFFFC107);
  
  /// Vermelho para alertas e indicadores
  static const Color alertRed = Color(0xFFF44336);

  // === SISTEMA DE CORES MATERIAL 3 ===
  
  static ColorScheme get lightColorScheme => const ColorScheme(
    brightness: Brightness.light,
    primary: primaryBlue,
    onPrimary: pureWhite,
    primaryContainer: lightBlue,
    onPrimaryContainer: darkBlue,
    secondary: accentBlue,
    onSecondary: pureWhite,
    secondaryContainer: lightBlue,
    onSecondaryContainer: darkBlue,
    tertiary: accentYellow,
    onTertiary: darkGray,
    tertiaryContainer: Color(0xFFFFF8E1),
    onTertiaryContainer: Color(0xFF3F2500),
    error: alertRed,
    errorContainer: Color(0xFFFFDAD6),
    onError: pureWhite,
    onErrorContainer: Color(0xFF410E0B),
    background: pureWhite,
    onBackground: darkGray,
    surface: pureWhite,
    onSurface: darkGray,
    surfaceVariant: lightGray,
    onSurfaceVariant: mediumGray,
    outline: Color(0xFFCCCCCC),
    onInverseSurface: pureWhite,
    inverseSurface: darkGray,
    inversePrimary: lightBlue,
    shadow: Color(0x1A000000),
    scrim: Color(0x80000000),
    outlineVariant: Color(0xFFE0E0E0),
    surfaceTint: primaryBlue,
  );

  static ColorScheme get darkColorScheme => const ColorScheme(
    brightness: Brightness.dark,
    primary: lightBlue,
    onPrimary: darkBlue,
    primaryContainer: darkBlue,
    onPrimaryContainer: lightBlue,
    secondary: accentBlue,
    onSecondary: darkGray,
    secondaryContainer: Color(0xFF004B8C),
    onSecondaryContainer: lightBlue,
    tertiary: accentYellow,
    onTertiary: darkGray,
    tertiaryContainer: Color(0xFF5A4A00),
    onTertiaryContainer: Color(0xFFFFF8E1),
    error: Color(0xFFFFB4AB),
    errorContainer: Color(0xFF93000A),
    onError: Color(0xFF690005),
    onErrorContainer: Color(0xFFFFDAD6),
    background: Color(0xFF121212),
    onBackground: Color(0xFFE1E1E1),
    surface: Color(0xFF121212),
    onSurface: Color(0xFFE1E1E1),
    surfaceVariant: Color(0xFF1E1E1E),
    onSurfaceVariant: Color(0xFFBBBBBB),
    outline: Color(0xFF555555),
    onInverseSurface: Color(0xFF121212),
    inverseSurface: Color(0xFFE1E1E1),
    inversePrimary: primaryBlue,
    shadow: Color(0x80000000),
    scrim: Color(0xCC000000),
    outlineVariant: Color(0xFF333333),
    surfaceTint: lightBlue,
  );

  // === TIPOGRAFIA PERSONALIZADA ===
  
  static TextTheme get textTheme => GoogleFonts.interTextTheme(
    const TextTheme(
      // Títulos principais
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.5,
        color: darkGray,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: -0.25,
        color: darkGray,
      ),
      displaySmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: darkGray,
      ),
      
      // Headlines
      headlineLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: darkGray,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: darkGray,
      ),
      headlineSmall: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: darkGray,
      ),
      
      // Títulos de seção
      titleLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: darkGray,
      ),
      titleMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: darkGray,
      ),
      titleSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: mediumGray,
      ),
      
      // Textos do corpo
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: darkGray,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: darkGray,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: mediumGray,
      ),
      
      // Labels e botões
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: 0.1,
        color: pureWhite,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.3,
        letterSpacing: 0.1,
        color: mediumGray,
      ),
      labelSmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        height: 1.3,
        letterSpacing: 0.1,
        color: mediumGray,
      ),
    ),
  );

  // === TEMA CLARO ===
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: lightColorScheme,
    textTheme: textTheme,
    fontFamily: GoogleFonts.inter().fontFamily,
    
    // AppBar personalizado
    appBarTheme: AppBarTheme(
      backgroundColor: pureWhite,
      foregroundColor: darkGray,
      elevation: 0,
      scrolledUnderElevation: 1,
      surfaceTintColor: lightGray,
      titleTextStyle: textTheme.headlineSmall?.copyWith(
        color: darkGray,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: const IconThemeData(color: darkGray),
    ),

    // Cards personalizados
    cardTheme: CardThemeData(
      color: pureWhite,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    // Botões personalizados
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: pureWhite,
        elevation: 2,
        shadowColor: primaryBlue.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        textStyle: textTheme.labelLarge,
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryBlue,
        side: const BorderSide(color: primaryBlue, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        textStyle: textTheme.labelLarge?.copyWith(color: primaryBlue),
      ),
    ),

    // Input fields personalizados
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: lightGray,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryBlue, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: alertRed, width: 1),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: textTheme.bodyMedium?.copyWith(color: mediumGray),
    ),

    // Bottom Navigation personalizado
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: pureWhite,
      selectedItemColor: primaryBlue,
      unselectedItemColor: mediumGray,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
    ),

    // Scaffold background
    scaffoldBackgroundColor: pureWhite,

    // Divisores
    dividerTheme: const DividerThemeData(
      color: Color(0xFFE0E0E0),
      thickness: 1,
      space: 1,
    ),
  );

  // === TEMA ESCURO ===
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    colorScheme: darkColorScheme,
    textTheme: textTheme.apply(
      bodyColor: const Color(0xFFE1E1E1),
      displayColor: const Color(0xFFE1E1E1),
    ),
    fontFamily: GoogleFonts.inter().fontFamily,
    
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF121212),
      foregroundColor: const Color(0xFFE1E1E1),
      elevation: 0,
      scrolledUnderElevation: 1,
      surfaceTintColor: const Color(0xFF1E1E1E),
      titleTextStyle: textTheme.headlineSmall?.copyWith(
        color: const Color(0xFFE1E1E1),
        fontWeight: FontWeight.w600,
      ),
      iconTheme: const IconThemeData(color: Color(0xFFE1E1E1)),
    ),

    cardTheme: CardThemeData(
      color: const Color(0xFF1E1E1E),
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    scaffoldBackgroundColor: const Color(0xFF121212),
  );

  // === ESTILOS AUXILIARES ===
  
  /// Sombra suave para cards e elementos elevados
  static List<BoxShadow> get softShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];

  /// Sombra para elementos interativos (botões, cards clicáveis)
  static List<BoxShadow> get interactiveShadow => [
    BoxShadow(
      color: primaryBlue.withOpacity(0.15),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  /// Bordas arredondadas padrão
  static BorderRadius get defaultBorderRadius => BorderRadius.circular(16);
  
  /// Bordas arredondadas pequenas
  static BorderRadius get smallBorderRadius => BorderRadius.circular(8);
  
  /// Bordas arredondadas grandes
  static BorderRadius get largeBorderRadius => BorderRadius.circular(24);

  /// Padding padrão para containers
  static const EdgeInsets defaultPadding = EdgeInsets.all(16);
  
  /// Padding pequeno
  static const EdgeInsets smallPadding = EdgeInsets.all(8);
  
  /// Padding grande
  static const EdgeInsets largePadding = EdgeInsets.all(24);

  /// Espaçamento entre elementos
  static const double defaultSpacing = 16;
  static const double smallSpacing = 8;
  static const double largeSpacing = 24;
}