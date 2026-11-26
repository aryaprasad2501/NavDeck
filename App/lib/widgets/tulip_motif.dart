import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/navdeck_theme.dart';

/// Resolves the harmonious botanical tulip color for a subject, ensuring
/// consistent subject identity across Subjects, Study Setup, and My Lists.
class SubjectTulipPalette {
  static Color resolve({
    required String subjectName,
    String? colorHex,
    bool isDark = false,
  }) {
    final normalized = subjectName.trim().toLowerCase();
    if (normalized.contains('math')) {
      return isDark ? const Color(0xFFE39AAA) : const Color(0xFFD98A9C);
    }
    if (normalized.contains('scien') ||
        normalized.contains('physic') ||
        normalized.contains('chemis') ||
        normalized.contains('biolog')) {
      return isDark ? const Color(0xFFACA0D6) : const Color(0xFF9B8EC7);
    }
    if (normalized.contains('hindi') ||
        normalized.contains('english') ||
        normalized.contains('sanskrit') ||
        normalized.contains('lang')) {
      return isDark ? const Color(0xFF8EB8AA) : const Color(0xFF7FA99B);
    }
    return NavDeckColors.fromHex(colorHex ?? '#D98A9C');
  }
}

/// Clean vector tulip icon representing a subject's identity.
class SubjectTulipIcon extends StatelessWidget {
  final String subjectName;
  final String? colorHex;
  final double size;
  final bool showBadgeBackground;

  const SubjectTulipIcon({
    super.key,
    required this.subjectName,
    this.colorHex,
    this.size = 38,
    this.showBadgeBackground = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final petalColor = SubjectTulipPalette.resolve(
      subjectName: subjectName,
      colorHex: colorHex,
      isDark: isDark,
    );
    final stemColor = isDark
        ? const Color(0xFF88B09B)
        : const Color(0xFF6B9683);

    if (!showBadgeBackground) {
      return SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _SubjectTulipPainter(
            petalColor: petalColor,
            stemColor: stemColor,
            isDark: isDark,
          ),
        ),
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: petalColor.withValues(alpha: isDark ? 0.18 : 0.14),
        borderRadius: BorderRadius.circular(size * 0.32),
        border: Border.all(
          color: petalColor.withValues(alpha: isDark ? 0.34 : 0.28),
          width: 1,
        ),
      ),
      padding: EdgeInsets.all(size * 0.17),
      child: CustomPaint(
        painter: _SubjectTulipPainter(
          petalColor: petalColor,
          stemColor: stemColor,
          isDark: isDark,
        ),
      ),
    );
  }
}

class _SubjectTulipPainter extends CustomPainter {
  final Color petalColor;
  final Color stemColor;
  final bool isDark;

  const _SubjectTulipPainter({
    required this.petalColor,
    required this.stemColor,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Subtle stem + cradled leaf base
    final stemPaint = Paint()
      ..color = stemColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = (w * 0.095).clamp(1.4, 2.5)
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawLine(
      Offset(w * 0.50, h * 0.64),
      Offset(w * 0.50, h * 0.93),
      stemPaint,
    );

    final leafPath = Path()
      ..moveTo(w * 0.27, h * 0.80)
      ..quadraticBezierTo(w * 0.50, h * 0.94, w * 0.73, h * 0.80);
    canvas.drawPath(leafPath, stemPaint);

    // Center petal (slightly deeper shade for layered depth)
    final centerPetalPaint = Paint()
      ..color = Color.lerp(
        petalColor,
        isDark ? Colors.white : Colors.black,
        0.10,
      )!
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final centerPetal = Path()
      ..moveTo(w * 0.50, h * 0.07)
      ..cubicTo(w * 0.69, h * 0.19, w * 0.69, h * 0.52, w * 0.50, h * 0.67)
      ..cubicTo(w * 0.31, h * 0.52, w * 0.31, h * 0.19, w * 0.50, h * 0.07)
      ..close();
    canvas.drawPath(centerPetal, centerPetalPaint);

    // Outer left and right petals
    final outerPetalPaint = Paint()
      ..color = petalColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final leftPetal = Path()
      ..moveTo(w * 0.24, h * 0.17)
      ..cubicTo(w * 0.14, h * 0.42, w * 0.25, h * 0.68, w * 0.50, h * 0.68)
      ..cubicTo(w * 0.45, h * 0.48, w * 0.40, h * 0.29, w * 0.24, h * 0.17)
      ..close();

    final rightPetal = Path()
      ..moveTo(w * 0.76, h * 0.17)
      ..cubicTo(w * 0.86, h * 0.42, w * 0.75, h * 0.68, w * 0.50, h * 0.68)
      ..cubicTo(w * 0.55, h * 0.48, w * 0.60, h * 0.29, w * 0.76, h * 0.17)
      ..close();

    canvas.drawPath(leftPetal, outerPetalPaint);
    canvas.drawPath(rightPetal, outerPetalPaint);

    // Delicate inner highlight line
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: isDark ? 0.22 : 0.38)
      ..style = PaintingStyle.stroke
      ..strokeWidth = (w * 0.045).clamp(0.8, 1.4)
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final leftHighlight = Path()
      ..moveTo(w * 0.27, h * 0.26)
      ..quadraticBezierTo(w * 0.26, h * 0.50, w * 0.44, h * 0.62);
    canvas.drawPath(leftHighlight, highlightPaint);
  }

  @override
  bool shouldRepaint(covariant _SubjectTulipPainter oldDelegate) {
    return oldDelegate.petalColor != petalColor ||
        oldDelegate.stemColor != stemColor ||
        oldDelegate.isDark != isDark;
  }
}

/// Delicate two-tulip botanical illustration used selectively in the
/// Home greeting card and empty-state accents.
class TulipBotanicalAccent extends StatelessWidget {
  final double width;
  final double height;
  final double opacity;

  const TulipBotanicalAccent({
    super.key,
    this.width = 92,
    this.height = 88,
    this.opacity = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Opacity(
      opacity: opacity,
      child: SizedBox(
        width: width,
        height: height,
        child: CustomPaint(
          painter: _TulipBotanicalPainter(isDark: isDark),
        ),
      ),
    );
  }
}

class _TulipBotanicalPainter extends CustomPainter {
  final bool isDark;

  const _TulipBotanicalPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final stemColor = isDark
        ? const Color(0xFF7FA896).withValues(alpha: 0.75)
        : const Color(0xFF6E9A86).withValues(alpha: 0.82);
    final leafColor = isDark
        ? const Color(0xFF6B9281).withValues(alpha: 0.46)
        : const Color(0xFF83AD9A).withValues(alpha: 0.55);
    final primaryRose = isDark
        ? const Color(0xFFE093A5)
        : const Color(0xFFD98A9C);
    final secondaryBlush = isDark
        ? const Color(0xFFC98296)
        : const Color(0xFFE8A8B8);

    // Soft sweeping leaves
    final leafPaint = Paint()
      ..color = leafColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final leftLeaf = Path()
      ..moveTo(w * 0.48, h * 0.96)
      ..quadraticBezierTo(w * 0.22, h * 0.74, w * 0.25, h * 0.48)
      ..quadraticBezierTo(w * 0.39, h * 0.66, w * 0.52, h * 0.96)
      ..close();
    canvas.drawPath(leftLeaf, leafPaint);

    final rightLeaf = Path()
      ..moveTo(w * 0.56, h * 0.96)
      ..quadraticBezierTo(w * 0.84, h * 0.76, w * 0.88, h * 0.50)
      ..quadraticBezierTo(w * 0.70, h * 0.68, w * 0.60, h * 0.96)
      ..close();
    canvas.drawPath(rightLeaf, leafPaint);

    // Graceful curved stems
    final stemPaint = Paint()
      ..color = stemColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final mainStem = Path()
      ..moveTo(w * 0.52, h * 0.96)
      ..quadraticBezierTo(w * 0.48, h * 0.66, w * 0.42, h * 0.38);
    canvas.drawPath(mainStem, stemPaint);

    final secondStem = Path()
      ..moveTo(w * 0.58, h * 0.96)
      ..quadraticBezierTo(w * 0.64, h * 0.70, w * 0.72, h * 0.46);
    canvas.drawPath(secondStem, stemPaint);

    // Draw main taller tulip head at (0.41, 0.26)
    _drawTulipBloom(
      canvas,
      center: Offset(w * 0.41, h * 0.27),
      bloomWidth: w * 0.31,
      bloomHeight: h * 0.31,
      angle: -0.14,
      outerColor: primaryRose,
      innerColor: secondaryBlush,
    );

    // Draw smaller companion tulip bud at (0.73, 0.37)
    _drawTulipBloom(
      canvas,
      center: Offset(w * 0.73, h * 0.37),
      bloomWidth: w * 0.24,
      bloomHeight: h * 0.25,
      angle: 0.20,
      outerColor: secondaryBlush,
      innerColor: primaryRose,
    );
  }

  void _drawTulipBloom(
    Canvas canvas, {
    required Offset center,
    required double bloomWidth,
    required double bloomHeight,
    required double angle,
    required Color outerColor,
    required Color innerColor,
  }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);

    final w = bloomWidth;
    final h = bloomHeight;

    final centerPaint = Paint()
      ..color = innerColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final midPetal = Path()
      ..moveTo(0, -h * 0.52)
      ..cubicTo(w * 0.34, -h * 0.30, w * 0.32, h * 0.28, 0, h * 0.48)
      ..cubicTo(-w * 0.32, h * 0.28, -w * 0.34, -h * 0.30, 0, -h * 0.52)
      ..close();
    canvas.drawPath(midPetal, centerPaint);

    final outerPaint = Paint()
      ..color = outerColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final leftPetal = Path()
      ..moveTo(-w * 0.38, -h * 0.36)
      ..cubicTo(-w * 0.54, h * 0.08, -w * 0.34, h * 0.48, 0, h * 0.48)
      ..cubicTo(-w * 0.08, h * 0.14, -w * 0.15, -h * 0.16, -w * 0.38, -h * 0.36)
      ..close();

    final rightPetal = Path()
      ..moveTo(w * 0.38, -h * 0.36)
      ..cubicTo(w * 0.54, h * 0.08, w * 0.34, h * 0.48, 0, h * 0.48)
      ..cubicTo(w * 0.08, h * 0.14, w * 0.15, -h * 0.16, w * 0.38, -h * 0.36)
      ..close();

    canvas.drawPath(leftPetal, outerPaint);
    canvas.drawPath(rightPetal, outerPaint);

    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: isDark ? 0.20 : 0.36)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final highlight = Path()
      ..moveTo(-w * 0.32, -h * 0.18)
      ..quadraticBezierTo(-w * 0.28, h * 0.18, -w * 0.05, h * 0.38);
    canvas.drawPath(highlight, highlightPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _TulipBotanicalPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}

/// Destination metadata for [FloatingWaveNavBar].
class _NavItemSpec {
  final String label;
  final IconData icon;
  final IconData activeIcon;

  const _NavItemSpec({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });
}

/// Refined floating pill bottom navigation bar with a gentle wavy top
/// contour and blush-pink active capsule.
class FloatingWaveNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const FloatingWaveNavBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  static const List<_NavItemSpec> _items = [
    _NavItemSpec(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    _NavItemSpec(
      label: 'Subjects',
      icon: Icons.menu_book_outlined,
      activeIcon: Icons.menu_book_rounded,
    ),
    _NavItemSpec(
      label: 'Practice',
      icon: Icons.tune_outlined,
      activeIcon: Icons.tune_rounded,
    ),
    _NavItemSpec(
      label: 'My Lists',
      icon: Icons.bookmarks_outlined,
      activeIcon: Icons.bookmarks_rounded,
    ),
    _NavItemSpec(
      label: 'Library',
      icon: Icons.inventory_2_outlined,
      activeIcon: Icons.inventory_2_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeFrac = (selectedIndex.clamp(0, _items.length - 1) + 0.5) /
        _items.length;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(14, 2, 14, 10),
      child: SizedBox(
        height: 68,
        child: CustomPaint(
          painter: _FloatingWavePillPainter(
            isDark: isDark,
            activeCenterFraction: activeFrac,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: List.generate(_items.length, (index) {
                final item = _items[index];
                final isSelected = index == selectedIndex;
                return Expanded(
                  child: _FloatingNavItem(
                    item: item,
                    isSelected: isSelected,
                    isDark: isDark,
                    onTap: () => onDestinationSelected(index),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _FloatingNavItem extends StatelessWidget {
  final _NavItemSpec item;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _FloatingNavItem({
    required this.item,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeRose = isDark
        ? const Color(0xFFD98A9C)
        : NavDeckColors.mutedRose;
    final inactiveColor = isDark
        ? const Color(0xFFB4ACB6)
        : const Color(0xFF7B7379);
    final activeLabelColor = isDark
        ? const Color(0xFFF3CED7)
        : const Color(0xFFB15D72);

    return Semantics(
      selected: isSelected,
      button: true,
      label: item.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(
                horizontal: isSelected ? 15 : 10,
                vertical: isSelected ? 5 : 4,
              ),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: isDark
                            ? [
                                const Color(0xFFE095A7),
                                const Color(0xFFC27285),
                              ]
                            : [
                                const Color(0xFFE39AAA),
                                NavDeckColors.mutedRose,
                              ],
                      )
                    : null,
                borderRadius: BorderRadius.circular(18),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: activeRose.withValues(
                            alpha: isDark ? 0.28 : 0.30,
                          ),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                isSelected ? item.activeIcon : item.icon,
                size: 20,
                color: isSelected ? Colors.white : inactiveColor,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: -0.1,
                color: isSelected ? activeLabelColor : inactiveColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FloatingWavePillPainter extends CustomPainter {
  final bool isDark;
  final double activeCenterFraction;

  const _FloatingWavePillPainter({
    required this.isDark,
    required this.activeCenterFraction,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final r = 26.0;

    // Build the pill silhouette with an organic, flowing wave along the top contour (Style B + E)
    final pillPath = _buildWavyPillPath(w, h, r, activeCenterFraction);

    // Soft floating elevation shadow
    final shadowPaint = Paint()
      ..color = isDark
          ? Colors.black.withValues(alpha: 0.44)
          : const Color(0xFF4A353B).withValues(alpha: 0.12)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);
    canvas.save();
    canvas.translate(0, 5);
    canvas.drawPath(pillPath, shadowPaint);
    canvas.restore();

    // Main pill surface with soft translucent cream / charcoal gradient
    final surfacePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: isDark
            ? [
                const Color(0xFF322C36).withValues(alpha: 0.96),
                const Color(0xFF251F28).withValues(alpha: 0.98),
              ]
            : [
                const Color(0xFFFFFDFC).withValues(alpha: 0.96),
                const Color(0xFFFAF2ED).withValues(alpha: 0.97),
              ],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawPath(pillPath, surfacePaint);

    // Subtle internal blush wave ribbon across the lower-to-middle half (Mixed Style B + E)
    canvas.save();
    canvas.clipPath(pillPath);
    final ribbonPath = Path()
      ..moveTo(0, h * 0.58)
      ..cubicTo(
        w * 0.22,
        h * 0.44,
        w * 0.46,
        h * 0.76,
        w * 0.72,
        h * 0.54,
      )
      ..quadraticBezierTo(w * 0.88, h * 0.44, w, h * 0.58)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final ribbonPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: isDark
            ? [
                const Color(0xFFD98A9C).withValues(alpha: 0.10),
                const Color(0xFF9B8EC7).withValues(alpha: 0.07),
                const Color(0xFFD98A9C).withValues(alpha: 0.12),
              ]
            : [
                const Color(0xFFF8DFE5).withValues(alpha: 0.58),
                const Color(0xFFF3E7EE).withValues(alpha: 0.40),
                const Color(0xFFF8DFE5).withValues(alpha: 0.58),
              ],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawPath(ribbonPath, ribbonPaint);
    canvas.restore();

    // Crisp outer border with gentle specular highlight
    final borderPaint = Paint()
      ..color = isDark
          ? const Color(0xFF4C4350).withValues(alpha: 0.85)
          : const Color(0xFFEAD8DC).withValues(alpha: 0.95)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..isAntiAlias = true;
    canvas.drawPath(pillPath, borderPaint);
  }

  Path _buildWavyPillPath(
    double w,
    double h,
    double r,
    double activeFraction,
  ) {
    final baseY = 7.5;
    final crestX = (w * activeFraction).clamp(r + 20.0, w - r - 20.0);
    final straightSpan = w - 2 * r;

    final path = Path()..moveTo(r, baseY);

    // Continuous flowing organic wave across the top edge
    const sampleCount = 36;
    for (var i = 1; i <= sampleCount; i++) {
      final t = i / sampleCount;
      final x = r + straightSpan * t;
      final dx = x - crestX;

      // Primary crest centered above active destination
      final crest = 6.6 * math.exp(- (dx * dx) / (2 * 28.0 * 28.0));

      // Flanking gentle troughs on either side of crest
      final troughDist = dx.abs() - 48.0;
      final trough = 2.4 * math.exp(- (troughDist * troughDist) / (2 * 22.0 * 22.0));

      // Subtle ambient undulating ripple across the span (Style E)
      final ambient = 1.3 * math.sin(t * 3.0 * math.pi);

      // Boundary fade so wave transitions seamlessly into rounded end caps
      final boundaryFade = math.sin(t * math.pi).clamp(0.0, 1.0);

      final y = baseY - (crest - trough + ambient) * boundaryFade;
      path.lineTo(x, y);
    }

    // Right rounded cap
    path.arcToPoint(
      Offset(w, h * 0.5),
      radius: Radius.circular(r),
      clockwise: true,
    );
    path.arcToPoint(
      Offset(w - r, h),
      radius: Radius.circular(r),
      clockwise: true,
    );

    // Flat bottom edge
    path.lineTo(r, h);

    // Left rounded cap
    path.arcToPoint(
      Offset(0, h * 0.5),
      radius: Radius.circular(r),
      clockwise: true,
    );
    path.arcToPoint(
      Offset(r, baseY),
      radius: Radius.circular(r),
      clockwise: true,
    );

    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant _FloatingWavePillPainter oldDelegate) {
    return oldDelegate.isDark != isDark ||
        oldDelegate.activeCenterFraction != activeCenterFraction;
  }
}
