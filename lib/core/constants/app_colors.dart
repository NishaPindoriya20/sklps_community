import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  // Brand Palette (Midnight Navy Blue #0E0F4B & Vibrant Amber Orange #F7A400)
  final Color primary; // Deep Royal Midnight Navy Blue (#0E0F4B) - Main Primary
  final Color onPrimary;
  final Color primaryDark;
  final Color primaryLight;
  final Color secondary; // Vibrant Amber Orange (#F7A400) - Content / Accent
  final Color onSecondary;
  final Color tertiary; // Vibrant Amber Orange (#F7A400) - Content / Accent
  final Color onTertiary;

  // Background & Surfaces
  final Color bg;
  final Color onBg;
  final Color surface;
  final Color onSurface;
  final Color card;
  final Color border;
  final Color inputBg;

  // Text Colors
  final Color textPrimary;
  final Color textSecondary;
  final Color textHint;

  // Status & Feedback Colors
  final Color success;
  final Color successBg;
  final Color warning;
  final Color warningBg;
  final Color error;
  final Color errorBg;
  final Color info;

  // Accents & Highlights
  final Color accentBlue;
  final Color accentBlueBg;
  final Color accentLightBlue;
  final Color accentYellow;
  final Color accentYellowBg;
  final Color accentGold;

  // Gradients
  final List<Color> primaryGradient;

  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryDark,
    required this.primaryLight,
    required this.secondary,
    required this.onSecondary,
    required this.tertiary,
    required this.onTertiary,
    required this.bg,
    required this.onBg,
    required this.surface,
    required this.onSurface,
    required this.card,
    required this.border,
    required this.inputBg,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.success,
    required this.successBg,
    required this.warning,
    required this.warningBg,
    required this.error,
    required this.errorBg,
    required this.info,
    required this.accentBlue,
    required this.accentBlueBg,
    required this.accentLightBlue,
    required this.accentYellow,
    required this.accentYellowBg,
    required this.accentGold,
    required this.primaryGradient,
  });

  // LIGHT PALETTE
  static const light = AppColors(
    primary: Color(0xFF0E0F4B), // Deep Royal Midnight Navy Blue (#0E0F4B) - Main Primary
    onPrimary: Colors.white,
    primaryDark: Color(0xFF070826),
    primaryLight: Color(0xFF1B1D6D),
    secondary: Color(0xFFF7A400), // Vibrant Amber Orange (#F7A400) - Content / Accent
    onSecondary: Colors.white,
    tertiary: Color(0xFFF7A400), // Vibrant Amber Orange (#F7A400) - Content / Accent
    onTertiary: Colors.white,
    bg: Color.fromARGB(255, 253, 254, 255), // Cool Blue-Tinted Canvas (Crisp Slate / Blue Tone)
    onBg: Color(0xFF0E0F4B),
    surface: Colors.white,
    onSurface: Color(0xFF1F2937),
    card: Colors.white,
    border: Color(0xFFE2E8F0), // Cool Blue-Grey Border
    inputBg: Colors.white,
    textPrimary: Color(0xFF1F2937),
    textSecondary: Color(0xFF6B7280),
    textHint: Color(0xFF9CA3AF),
    success: Color(0xFF10B981),
    successBg: Color(0xFFECFDF5),
    warning: Color(0xFFF7A400),
    warningBg: Color(0xFFFFF7E6),
    error: Color(0xFFEF4444),
    errorBg: Color(0xFFFEF2F2),
    info: Color(0xFF0E0F4B),
    accentBlue: Color(0xFF0E0F4B),
    accentBlueBg: Color(0xFFEEF0FA),
    accentLightBlue: Color(0xFF93C5FD),
    accentYellow: Color(0xFFF7A400),
    accentYellowBg: Color(0xFFFFF7E6),
    accentGold: Color(0xFFF7A400),
    primaryGradient: [
      Color(0xFF0E0F4B),
      Color(0xFF1B1D6D),
    ],
  );

  // DARK PALETTE
  static const dark = AppColors(
    primary: Color(0xFF24277E),
    onPrimary: Colors.white,
    primaryDark: Color(0xFF0E0F4B),
    primaryLight: Color(0xFF3B3FA8),
    secondary: Color(0xFFF7A400),
    onSecondary: Colors.white,
    tertiary: Color(0xFFF7A400),
    onTertiary: Colors.white,
    bg: Color(0xFF07081A),
    onBg: Colors.white,
    surface: Color(0xFF0E0F2B),
    onSurface: Colors.white,
    card: Color(0xFF0E0F2B),
    border: Color(0xFF1D1F4D),
    inputBg: Color(0xFF0E0F2B),
    textPrimary: Colors.white,
    textSecondary: Color(0xFFA5A8C4),
    textHint: Color(0xFF6F7394),
    success: Color(0xFF10B981),
    successBg: Color(0xFF064E3B),
    warning: Color(0xFFF7A400),
    warningBg: Color(0xFF332200),
    error: Color(0xFFEF4444),
    errorBg: Color(0xFF4C0519),
    info: Color(0xFF5B67EA),
    accentBlue: Color(0xFF5B67EA),
    accentBlueBg: Color(0xFF12143B),
    accentLightBlue: Color(0xFF93C5FD),
    accentYellow: Color(0xFFF7A400),
    accentYellowBg: Color(0xFF332200),
    accentGold: Color(0xFFF7A400),
    primaryGradient: [
      Color(0xFF24277E),
      Color(0xFF0E0F4B),
    ],
  );

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryDark,
    Color? primaryLight,
    Color? secondary,
    Color? onSecondary,
    Color? tertiary,
    Color? onTertiary,
    Color? bg,
    Color? onBg,
    Color? surface,
    Color? onSurface,
    Color? card,
    Color? border,
    Color? inputBg,
    Color? textPrimary,
    Color? textSecondary,
    Color? textHint,
    Color? success,
    Color? successBg,
    Color? warning,
    Color? warningBg,
    Color? error,
    Color? errorBg,
    Color? info,
    Color? accentBlue,
    Color? accentBlueBg,
    Color? accentLightBlue,
    Color? accentYellow,
    Color? accentYellowBg,
    Color? accentGold,
    List<Color>? primaryGradient,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryDark: primaryDark ?? this.primaryDark,
      primaryLight: primaryLight ?? this.primaryLight,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      tertiary: tertiary ?? this.tertiary,
      onTertiary: onTertiary ?? this.onTertiary,
      bg: bg ?? this.bg,
      onBg: onBg ?? this.onBg,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      card: card ?? this.card,
      border: border ?? this.border,
      inputBg: inputBg ?? this.inputBg,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textHint: textHint ?? this.textHint,
      success: success ?? this.success,
      successBg: successBg ?? this.successBg,
      warning: warning ?? this.warning,
      warningBg: warningBg ?? this.warningBg,
      error: error ?? this.error,
      errorBg: errorBg ?? this.errorBg,
      info: info ?? this.info,
      accentBlue: accentBlue ?? this.accentBlue,
      accentBlueBg: accentBlueBg ?? this.accentBlueBg,
      accentLightBlue: accentLightBlue ?? this.accentLightBlue,
      accentYellow: accentYellow ?? this.accentYellow,
      accentYellowBg: accentYellowBg ?? this.accentYellowBg,
      accentGold: accentGold ?? this.accentGold,
      primaryGradient: primaryGradient ?? this.primaryGradient,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      onTertiary: Color.lerp(onTertiary, other.onTertiary, t)!,
      bg: Color.lerp(bg, other.bg, t)!,
      onBg: Color.lerp(onBg, other.onBg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      card: Color.lerp(card, other.card, t)!,
      border: Color.lerp(border, other.border, t)!,
      inputBg: Color.lerp(inputBg, other.inputBg, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      success: Color.lerp(success, other.success, t)!,
      successBg: Color.lerp(successBg, other.successBg, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningBg: Color.lerp(warningBg, other.warningBg, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorBg: Color.lerp(errorBg, other.errorBg, t)!,
      info: Color.lerp(info, other.info, t)!,
      accentBlue: Color.lerp(accentBlue, other.accentBlue, t)!,
      accentBlueBg: Color.lerp(accentBlueBg, other.accentBlueBg, t)!,
      accentLightBlue: Color.lerp(accentLightBlue, other.accentLightBlue, t)!,
      accentYellow: Color.lerp(accentYellow, other.accentYellow, t)!,
      accentYellowBg: Color.lerp(accentYellowBg, other.accentYellowBg, t)!,
      accentGold: Color.lerp(accentGold, other.accentGold, t)!,
      primaryGradient: t < 0.5 ? primaryGradient : other.primaryGradient,
    );
  }
}

// ==================== BUILDCONTEXT SHORTCUT GETTERS ====================
extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  AppColors get appColors =>
      Theme.of(this).extension<AppColors>() ??
      (isDark ? AppColors.dark : AppColors.light);

  // Core Brand Colors
  Color get primary => appColors.primary;
  Color get onPrimary => appColors.onPrimary;
  Color get primaryDark => appColors.primaryDark;
  Color get primaryLight => appColors.primaryLight;
  Color get secondary => appColors.secondary;
  Color get onSecondary => appColors.onSecondary;
  Color get tertiary => appColors.tertiary;
  Color get onTertiary => appColors.onTertiary;

  // Backgrounds & Surfaces
  Color get bg => appColors.bg;
  Color get scaffold => appColors.bg;
  Color get onBg => appColors.onBg;
  Color get surface => appColors.surface;
  Color get onSurface => appColors.onSurface;
  Color get card => appColors.card;
  Color get border => appColors.border;
  Color get inputBg => appColors.inputBg;

  // Text Colors
  Color get textPrimary => appColors.textPrimary;
  Color get textSecondary => appColors.textSecondary;
  Color get textHint => appColors.textHint;

  // Feedback & Status Colors
  Color get success => appColors.success;
  Color get successBg => appColors.successBg;
  Color get warning => appColors.warning;
  Color get warningBg => appColors.warningBg;
  Color get error => appColors.error;
  Color get errorBg => appColors.errorBg;
  Color get info => appColors.info;

  // Samaj Accents
  Color get accentBlue => appColors.accentBlue;
  Color get accentBlueBg => appColors.accentBlueBg;
  Color get accentLightBlue => appColors.accentLightBlue;
  Color get accentYellow => appColors.accentYellow;
  Color get accentYellowBg => appColors.accentYellowBg;
  Color get accentGold => appColors.accentGold;

  // Social Media Brand Colors
  Color get brandFacebook => const Color(0xFF1877F2);
  Color get brandYouTube => const Color(0xFFFF0000);
  Color get brandWhatsApp => const Color(0xFF25D366);
  Color get brandX => const Color(0xFF0F1419);
  List<Color> get brandInstagramGradient => const [
    Color(0xFF833AB4),
    Color(0xFFFD1D1D),
    Color(0xFFF77737),
  ];

  // Gradients
  List<Color> get primaryGradient => appColors.primaryGradient;
}
