
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../navigation/app_routes.dart';

// ─── Brand color for splash ────────────────────────────────────────────────
const Color _kBg = Color(0xFF3B39C8);

const Color _kGold = Color(0xFFFFC107);
const Color _kGoldDark = Color(0xFFFFA000);

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.forward();

    Future.delayed(const Duration(milliseconds: 2600), () {
      if (mounted) Get.offAllNamed(AppRoutes.login);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: _kBg,
      body: Stack(
        children: [
          // ── Scattered decorative shapes ─────────────────────────────────
          const Positioned.fill(child: _BackgroundDecorations()),

          // ── Main content ────────────────────────────────────────────────
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SlideTransition(
                position: _slideAnim,
                child: Column(
                  children: [
                    // Top section — logo + text
                    Expanded(
                      flex: 5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const _AppLogo(),
                          const SizedBox(height: 28),
                          const Text(
                            'জমা',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'আপনার ব্যবসার স্মার্ট সাথী',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white.withValues(alpha: 0.75),
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Bottom shop illustration
                    SizedBox(
                      height: size.height * 0.30,
                      child: const _ShopIllustration(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── App Logo ───────────────────────────────────────────────────────────────
class _AppLogo extends StatelessWidget {
  const _AppLogo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 110,
      height: 120,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Shadow / base glow
          Positioned(
            bottom: 0,
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
          // White bag body
          Positioned(
            bottom: 6,
            child: Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 20, 14, 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _Bar(heightFraction: 0.55, color: _kGoldDark),
                    _Bar(heightFraction: 1.0, color: _kGold),
                    _Bar(heightFraction: 0.72, color: _kGoldDark),
                  ],
                ),
              ),
            ),
          ),
          // Bag handle arc
          Positioned(
            top: 0,
            child: CustomPaint(
              size: const Size(48, 28),
              painter: _HandlePainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final double heightFraction;
  final Color color;
  const _Bar({required this.heightFraction, required this.color});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: 14,
        height: 42 * heightFraction,
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(4),
          ),
        ),
      ),
    );
  }
}

class _HandlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2E2CB0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(4, size.height)
      ..quadraticBezierTo(size.width / 2, -4, size.width - 4, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Background Decorations ─────────────────────────────────────────────────
class _BackgroundDecorations extends StatelessWidget {
  const _BackgroundDecorations();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DecorationPainter(),
    );
  }
}

class _DecorationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;

    // Scattered diamond/rhombus shapes
    final shapes = [
      (size.width * 0.12, size.height * 0.08, 10.0),
      (size.width * 0.82, size.height * 0.06, 8.0),
      (size.width * 0.92, size.height * 0.15, 6.0),
      (size.width * 0.07, size.height * 0.20, 6.0),
      (size.width * 0.75, size.height * 0.25, 10.0),
      (size.width * 0.20, size.height * 0.35, 5.0),
      (size.width * 0.88, size.height * 0.40, 7.0),
    ];

    for (final s in shapes) {
      _drawDiamond(canvas, Offset(s.$1, s.$2), s.$3, paint);
    }

    // Larger soft circles
    final circlePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(size.width * 0.85, size.height * 0.08), 50, circlePaint);
    canvas.drawCircle(Offset(size.width * 0.05, size.height * 0.60), 40, circlePaint);
  }

  void _drawDiamond(Canvas canvas, Offset center, double r, Paint paint) {
    final path = Path()
      ..moveTo(center.dx, center.dy - r)
      ..lineTo(center.dx + r * 0.7, center.dy)
      ..lineTo(center.dx, center.dy + r)
      ..lineTo(center.dx - r * 0.7, center.dy)
      ..close();
    canvas.drawPath(path, paint);

    // Outline version (hollow)
    final outlinePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawPath(path, outlinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Shop Illustration ──────────────────────────────────────────────────────
class _ShopIllustration extends StatelessWidget {
  const _ShopIllustration();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: [
        // Ground fade
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: 30,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withValues(alpha: 0.15)],
              ),
            ),
          ),
        ),

        // Left plant
        const Positioned(left: 20, bottom: 0, child: _Plant(isLeft: true, scale: 0.9)),

        // Right plant
        const Positioned(right: 20, bottom: 0, child: _Plant(isLeft: false, scale: 0.9)),

        // Left tree (far)
        const Positioned(left: 0, bottom: 10, child: _SmallTree()),

        // Right tree (far)
        const Positioned(right: 0, bottom: 10, child: _SmallTree()),

        // Shop building — centered
        const Positioned(
          bottom: 0,
          child: _ShopBuilding(),
        ),
      ],
    );
  }
}

class _ShopBuilding extends StatelessWidget {
  const _ShopBuilding();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Awning
          CustomPaint(
            size: const Size(220, 40),
            painter: _AwningPainter(),
          ),
          // Building body
          Container(
            width: 200,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(6),
                bottomRight: Radius.circular(6),
              ),
            ),
            child: Stack(
              children: [
                // Left window
                Positioned(
                  left: 16,
                  top: 14,
                  child: _Window(),
                ),
                // Right window
                Positioned(
                  right: 16,
                  top: 14,
                  child: _Window(),
                ),
                // Center door
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Center(child: _Door()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AwningPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Awning base (trapezoid)
    final bgPaint = Paint()..color = const Color(0xFF5250E0);
    final path = Path()
      ..moveTo(10, h)
      ..lineTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w - 10, h)
      ..close();
    canvas.drawPath(path, bgPaint);

    // White stripes
    final stripePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..style = PaintingStyle.fill;

    final stripeCount = 6;
    final stripeW = w / (stripeCount * 2);
    for (int i = 0; i < stripeCount; i++) {
      final x = i * stripeW * 2;
      final topX = x + (10 * x / w);
      final bottomX = topX - 5;
      final stripeP = Path()
        ..moveTo(topX, 0)
        ..lineTo(topX + stripeW, 0)
        ..lineTo(bottomX + stripeW - 2, h)
        ..lineTo(bottomX - 2, h)
        ..close();
      canvas.drawPath(stripeP, stripePaint);
    }

    // Bottom scallop edge
    final scallop = Paint()
      ..color = const Color(0xFF5250E0)
      ..style = PaintingStyle.fill;

    final scallopPath = Path();
    final scallopCount = 8;
    final scallopW = (w - 20) / scallopCount;
    scallopPath.moveTo(10, h);
    for (int i = 0; i < scallopCount; i++) {
      final startX = 10 + i * scallopW;
      scallopPath.quadraticBezierTo(
        startX + scallopW / 2,
        h + 10,
        startX + scallopW,
        h,
      );
    }
    scallopPath.lineTo(w - 10, h - 8);
    scallopPath.lineTo(10, h - 8);
    scallopPath.close();
    canvas.drawPath(scallopPath, scallop);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Window extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 36,
      decoration: BoxDecoration(
        color: const Color(0xFFB0ADEE).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFF9090CC).withValues(alpha: 0.6), width: 1.5),
      ),
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD5D3F5).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD5D3F5).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Door extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFF5250E0).withValues(alpha: 0.85),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
        ),
        border: Border.all(color: const Color(0xFF4040C0), width: 1.5),
      ),
      child: Center(
        child: Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            color: _kGold,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

// ─── Plants ─────────────────────────────────────────────────────────────────
class _Plant extends StatelessWidget {
  final bool isLeft;
  final double scale;
  const _Plant({required this.isLeft, this.scale = 1.0});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        width: 36,
        height: 60,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // Pot
            Positioned(
              bottom: 0,
              child: Container(
                width: 24,
                height: 18,
                decoration: BoxDecoration(
                  color: const Color(0xFF8B6914),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            // Stem
            Positioned(
              bottom: 16,
              child: Container(width: 3, height: 20, color: const Color(0xFF2D7A2D)),
            ),
            // Leaves
            Positioned(
              bottom: 26,
              left: isLeft ? 2 : null,
              right: isLeft ? null : 2,
              child: Transform.rotate(
                angle: isLeft ? -0.4 : 0.4,
                child: Container(
                  width: 22,
                  height: 14,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3A9A3A),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 34,
              child: Transform.rotate(
                angle: isLeft ? 0.3 : -0.3,
                child: Container(
                  width: 20,
                  height: 12,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4CAF50),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallTree extends StatelessWidget {
  const _SmallTree();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: 70,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Trunk
          Positioned(
            bottom: 0,
            child: Container(width: 5, height: 25, color: const Color(0xFF8B6914)),
          ),
          // Foliage layers
          Positioned(
            bottom: 20,
            child: _TriangleFoliage(width: 28, height: 22, color: const Color(0xFF2E7D32)),
          ),
          Positioned(
            bottom: 32,
            child: _TriangleFoliage(width: 22, height: 18, color: const Color(0xFF388E3C)),
          ),
          Positioned(
            bottom: 42,
            child: _TriangleFoliage(width: 16, height: 14, color: const Color(0xFF43A047)),
          ),
        ],
      ),
    );
  }
}

class _TriangleFoliage extends StatelessWidget {
  final double width;
  final double height;
  final Color color;
  const _TriangleFoliage({required this.width, required this.height, required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _TrianglePainter(color),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final Color color;
  const _TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

