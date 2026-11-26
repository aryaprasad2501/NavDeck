import 'package:flutter/material.dart';

class NavDeckColors {
  // Light Palette (Warm Cream + Muted Rose, Lavender, Sage Green, Calm Blue)
  static const Color creamBg = Color(0xFFFBF8F3);
  static const Color warmSurface = Color(0xFFFFFFFF);
  static const Color warmCardAlt = Color(0xFFF5EFE6);
  static const Color borderSubtle = Color(0xFFE8DFD3);

  static const Color mutedRose = Color(0xFFC97387);
  static const Color roseSoft = Color(0xFFF8E8EC);

  static const Color lavender = Color(0xFF887BB0);
  static const Color lavenderSoft = Color(0xFFEEEBF7);

  static const Color sageGreen = Color(0xFF5D9482);
  static const Color sageSoft = Color(0xFFE6F2EE);

  static const Color calmBlue = Color(0xFF5B86B0);
  static const Color blueSoft = Color(0xFFE8F0F8);

  static const Color warmAmber = Color(0xFFC88A4B);
  static const Color amberSoft = Color(0xFFFBF1E4);

  static const Color inkDark = Color(0xFF2D2632);
  static const Color inkMuted = Color(0xFF6E6574);

  // Dark Palette
  static const Color darkBg = Color(0xFF1A171E);
  static const Color darkSurface = Color(0xFF24202A);
  static const Color darkCardAlt = Color(0xFF2E2936);
  static const Color darkBorder = Color(0xFF3A3444);
  static const Color darkInk = Color(0xFFF4EFEA);
  static const Color darkInkMuted = Color(0xFFB3AAB8);

  static Color fromHex(String hex) {
    final cleaned = hex.replaceAll('#', '').trim();
    if (cleaned.length == 6) {
      final val = int.tryParse('FF$cleaned', radix: 16);
      if (val != null) return Color(val);
    }
    return mutedRose;
  }
}

class NavDeckTheme {
  static ThemeData lightTheme() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: NavDeckColors.mutedRose,
      brightness: Brightness.light,
      primary: NavDeckColors.mutedRose,
      secondary: NavDeckColors.lavender,
      tertiary: NavDeckColors.sageGreen,
      surface: NavDeckColors.warmSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: NavDeckColors.creamBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: NavDeckColors.creamBg,
        foregroundColor: NavDeckColors.inkDark,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: NavDeckColors.inkDark,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: NavDeckColors.warmSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: NavDeckColors.borderSubtle, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: NavDeckColors.warmSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: NavDeckColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: NavDeckColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: NavDeckColors.mutedRose, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: NavDeckColors.warmSurface,
        indicatorColor: NavDeckColors.roseSoft,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: NavDeckColors.mutedRose,
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: NavDeckColors.inkMuted,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: NavDeckColors.mutedRose,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: NavDeckColors.inkDark,
          side: const BorderSide(color: NavDeckColors.borderSubtle),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: NavDeckColors.warmCardAlt,
        selectedColor: NavDeckColors.roseSoft,
        side: const BorderSide(color: NavDeckColors.borderSubtle),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        labelStyle: const TextStyle(fontSize: 13, color: NavDeckColors.inkDark),
      ),
    );
  }

  static ThemeData darkTheme() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: NavDeckColors.mutedRose,
      brightness: Brightness.dark,
      primary: const Color(0xFFE294A6),
      secondary: const Color(0xFFB3A6DB),
      tertiary: const Color(0xFF7CB8A4),
      surface: NavDeckColors.darkSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: NavDeckColors.darkBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: NavDeckColors.darkBg,
        foregroundColor: NavDeckColors.darkInk,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: NavDeckColors.darkInk,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: NavDeckColors.darkSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: NavDeckColors.darkBorder, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: NavDeckColors.darkSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: NavDeckColors.darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: NavDeckColors.darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE294A6), width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: NavDeckColors.darkSurface,
        indicatorColor: const Color(0xFF3E2932),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFFE294A6),
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: NavDeckColors.darkInkMuted,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFD98A9C),
          foregroundColor: NavDeckColors.darkBg,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
    );
  }
}

/// NavDeck app logo widget displaying the tulip-and-open-book brand icon
/// with automatic Light and Dark mode variants.
class NavDeckLogoIcon extends StatelessWidget {
  final double size;

  const NavDeckLogoIcon({super.key, this.size = 36});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final assetPath = isDark
        ? 'assets/icons/navdeck_icon_dark.png'
        : 'assets/icons/navdeck_icon_light.png';

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.26),
        border: Border.all(
          color: isDark
              ? const Color(0xFF4A3D44)
              : NavDeckColors.mutedRose.withValues(alpha: 0.25),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.24 : 0.06),
            blurRadius: 4,
            offset: const Offset(0, 1.5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.24),
        child: Image.asset(
          assetPath,
          width: size,
          height: size,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          errorBuilder: (_, __, ___) => CustomPaint(
            painter: _DeckLogoPainter(),
          ),
        ),
      ),
    );
  }
}

class _DeckLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Back card (Sage Green tilted)
    canvas.save();
    canvas.translate(w * 0.5, h * 0.5);
    canvas.rotate(-0.14);
    final backRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(-w * 0.04, -h * 0.03), width: w * 0.68, height: h * 0.78),
      Radius.circular(w * 0.14),
    );
    canvas.drawRRect(backRect, Paint()..color = NavDeckColors.sageGreen);
    canvas.restore();

    // Middle card (Lavender tilted)
    canvas.save();
    canvas.translate(w * 0.5, h * 0.5);
    canvas.rotate(0.08);
    final midRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.04, -h * 0.01), width: w * 0.68, height: h * 0.78),
      Radius.circular(w * 0.14),
    );
    canvas.drawRRect(midRect, Paint()..color = NavDeckColors.lavender);
    canvas.restore();

    // Front card (Muted Rose)
    final frontRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.54), width: w * 0.68, height: h * 0.78),
      Radius.circular(w * 0.14),
    );
    canvas.drawRRect(frontRect, Paint()..color = NavDeckColors.mutedRose);

    // Cream study lines inside front card
    final linePaint = Paint()
      ..color = const Color(0xFFFBF8F3)
      ..strokeWidth = w * 0.065
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(w * 0.32, h * 0.38),
      Offset(w * 0.68, h * 0.38),
      linePaint,
    );
    canvas.drawLine(
      Offset(w * 0.32, h * 0.53),
      Offset(w * 0.62, h * 0.53),
      linePaint,
    );
    canvas.drawCircle(
      Offset(w * 0.36, h * 0.69),
      w * 0.045,
      Paint()..color = const Color(0xFFFBF8F3),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
