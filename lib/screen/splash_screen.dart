import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'join_page_route.dart';
import 'join_screen_1.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // ── Animation Controllers ──
  late final AnimationController _masterController;
  late final List<Animation<double>> _fadeAnimations;
  late final List<Animation<Offset>> _slideAnimations;

  // 5 groups: (0) header/logo, (1) slogan+subtitle, (2) 3D card, (3) step items, (4) bottom CTA
  static const int _groupCount = 5;
  static const Duration _totalDuration = Duration(milliseconds: 1800);

  @override
  void initState() {
    super.initState();

    _masterController = AnimationController(
      vsync: this,
      duration: _totalDuration,
    );

    _fadeAnimations = List.generate(_groupCount, (i) {
      // Each group occupies ~30% of timeline, staggered by ~15%
      final start = i * 0.15;
      final end = (start + 0.35).clamp(0.0, 1.0);
      return CurvedAnimation(
        parent: _masterController,
        curve: Interval(start, end, curve: Curves.easeOut),
      ).drive(Tween<double>(begin: 0.0, end: 1.0));
    });

    _slideAnimations = List.generate(_groupCount, (i) {
      final start = i * 0.15;
      final end = (start + 0.35).clamp(0.0, 1.0);
      return CurvedAnimation(
        parent: _masterController,
        curve: Interval(start, end, curve: Curves.easeOut),
      ).drive(
        Tween<Offset>(
          begin: const Offset(0, 0.12),
          end: Offset.zero,
        ),
      );
    });

    // Start the sequence after a brief pause
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _masterController.forward();
    });
  }

  @override
  void dispose() {
    _masterController.dispose();
    super.dispose();
  }

  Widget _animatedGroup(int index, Widget child) {
    return AnimatedBuilder(
      animation: _masterController,
      builder: (context, _) {
        return Opacity(
          opacity: _fadeAnimations[index].value,
          child: SlideTransition(
            position: _slideAnimations[index],
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: Column(
        children: [
          // ── Scrollable content area ──
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: MediaQuery.of(context).padding.top + 16),

                  // ═══════════════════════════════════════
                  // GROUP 0: Top bar — Logo + Login
                  // ═══════════════════════════════════════
                  _animatedGroup(
                    0,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Brand logo
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF615FFF),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  'R',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'ROUTE:UP',
                                style: TextStyle(
                                  color: Color(0xFF1A1A2E),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 2.5,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // ═══════════════════════════════════════
                  // GROUP 1: Slogan + Subtitle
                  // ═══════════════════════════════════════
                  _animatedGroup(
                    1,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Tag line
                          const Text(
                            '성장 기반 커리어 라우팅',
                            style: TextStyle(
                              color: Color(0xFF5B5FC7),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(height: 14),
                          // Main headline
                          const Text(
                            '나의 다음 스텝을\n데이터로 명확하게',
                            style: TextStyle(
                              color: Color(0xFF0D0D0D),
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              height: 1.35,
                              letterSpacing: -0.8,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Description
                          const Text(
                            'Route:Up은 경력 데이터와 목표를 바탕으로 당신만의 성장 경로를 설계해 드려요.',
                            style: TextStyle(
                              color: Color(0xFF8A8A8A),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.6,
                              letterSpacing: -0.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),

                  // ═══════════════════════════════════════
                  // GROUP 2: 3D Growth Graph Card
                  // ═══════════════════════════════════════
                  _animatedGroup(
                    2,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: _build3DGraphCard(screenWidth),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ═══════════════════════════════════════
                  // GROUP 3: Step items
                  // ═══════════════════════════════════════
                  _animatedGroup(
                    3,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          _buildStepItem(
                            icon: _buildStepBadge(),
                            title: '단 3분, 현재 위치 진단',
                            subtitle: '질문에 답하면 성장 단계가 즉시 분석돼요.',
                          ),
                          const SizedBox(height: 12),
                          _buildStepItem(
                            icon: _buildRouteBadge(),
                            title: '나에게 맞는 성장 루트 제안',
                            subtitle: 'AI가 최적의 커리어 경로를 추천해드려요.',
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Extra bottom space so content doesn't hide behind fixed CTA
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // ═══════════════════════════════════════
          // GROUP 4: Bottom CTA — fixed at bottom
          // ═══════════════════════════════════════
          _animatedGroup(
            4,
            Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                bottom: bottomPadding + 16,
                top: 8,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // CTA Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation,
                                secondaryAnimation) =>
                            const LoginScreen(),
                            transitionsBuilder: (context, animation,
                                secondaryAnimation, child) {
                              return FadeTransition(
                                opacity: CurvedAnimation(
                                  parent: animation,
                                  curve: Curves.easeOut,
                                ),
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                    begin: const Offset(0, 0.05),
                                    end: Offset.zero,
                                  ).animate(CurvedAnimation(
                                    parent: animation,
                                    curve: Curves.easeOut,
                                  )),
                                  child: child,
                                ),
                              );
                            },
                            transitionDuration:
                            const Duration(milliseconds: 350),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF615FFF),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Route:Up 시작하기',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Sub-link
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        joinPageRoute(const JoinScreen1()),
                      );
                    },
                    child: const Text(
                      'Route:Up이 처음이신가요?',
                      style: TextStyle(
                        color: Color(0xFFAAAAAA),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFFBBBBBB),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════
  // 3D Growth Graph Card
  // ═══════════════════════════════════════════════════
  Widget _build3DGraphCard(double screenWidth) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4FB),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.only(top: 40, bottom: 32),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 3D-style graph illustration (custom painted)
            Center(
              child: SizedBox(
                width: 220,
                height: 180,
                child: CustomPaint(
                  painter: _GrowthGraph3DPainter(),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              '성장 궤적을 한눈에',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF1A1A2E),
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '경력·역량·목표를 연결한 3D 성장 그래프를 통해\n지금 위치와 다음 스텝을 명확히 확인해요.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF8A8A8A),
                fontSize: 13,
                fontWeight: FontWeight.w400,
                height: 1.55,
                letterSpacing: -0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Step item row ──
  Widget _buildStepItem({
    required Widget icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEEEF0), width: 1),
      ),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1A1A2E),
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF9A9A9A),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepBadge() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C6FE0), Color(0xFF4A4DC4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: const Text(
        'STEP',
        style: TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildRouteBadge() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8B8FEA), Color(0xFF5B5FC7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: const Icon(
        Icons.route_rounded,
        color: Colors.white,
        size: 22,
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
// Custom Painter: 3D-style bar graph illustration
// Mimics the frosted-glass, isometric 3D chart from design
// ═══════════════════════════════════════════════════════
class _GrowthGraph3DPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2 + 10;

    // ── Shadow / base ellipse ──
    final shadowPaint = Paint()
      ..color = const Color(0xFF2E3192).withOpacity(0.08)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy + 60), width: 180, height: 30),
      shadowPaint,
    );

    // ── 3D Bar parameters ──
    // Three bars: short, medium, tall
    final barData = [
      {'x': cx - 55.0, 'h': 60.0, 'color': const Color(0xFF5B5FC7)},
      {'x': cx - 5.0, 'h': 95.0, 'color': const Color(0xFF7B7FE8)},
      {'x': cx + 45.0, 'h': 75.0, 'color': const Color(0xFF9B9FFA)},
    ];

    for (final bar in barData) {
      final bx = bar['x'] as double;
      final bh = bar['h'] as double;
      final color = bar['color'] as Color;
      _draw3DBar(canvas, bx, cy + 30, 40, bh, color);
    }

    // ── Floating decorative dots ──
    _drawFloatingDot(canvas, cx - 65, cy - 55, 10, const Color(0xFFB8BBFF));
    _drawFloatingDot(canvas, cx + 5, cy - 65, 7, const Color(0xFF7B7FE8));
    _drawFloatingDot(canvas, cx + 60, cy - 45, 12, const Color(0xFF5B5FC7));
    _drawFloatingDot(canvas, cx - 30, cy - 30, 5, const Color(0xFFD0D2FF));

    // ── Accent circle orbs (mimicking the 3D spheres in design) ──
    _drawOrb(canvas, cx - 48, cy - 20, 14, const Color(0xFF2E3192));
    _drawOrb(canvas, cx + 15, cy - 40, 10, const Color(0xFF5B5FC7));
    _drawOrb(canvas, cx + 55, cy - 15, 8, const Color(0xFFAAAEFF));
  }

  void _draw3DBar(
      Canvas canvas, double x, double baseY, double w, double h, Color color) {
    final depth = 12.0;

    // Front face
    final frontRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(x, baseY - h, w, h),
      const Radius.circular(8),
    );
    final frontPaint = Paint()
      ..shader = LinearGradient(
        colors: [color, color.withOpacity(0.7)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(x, baseY - h, w, h));
    canvas.drawRRect(frontRect, frontPaint);

    // Top face (isometric illusion)
    final topPath = Path()
      ..moveTo(x + 4, baseY - h)
      ..lineTo(x + 4 + depth, baseY - h - depth)
      ..lineTo(x + w - 4 + depth, baseY - h - depth)
      ..lineTo(x + w - 4, baseY - h)
      ..close();
    final topPaint = Paint()
      ..color = color.withOpacity(0.45);
    canvas.drawPath(topPath, topPaint);

    // Right face (isometric illusion)
    final rightPath = Path()
      ..moveTo(x + w, baseY - h + 8)
      ..lineTo(x + w + depth, baseY - h - depth + 8)
      ..lineTo(x + w + depth, baseY - depth + 4)
      ..lineTo(x + w, baseY)
      ..close();
    final rightPaint = Paint()
      ..color = color.withOpacity(0.3);
    canvas.drawPath(rightPath, rightPaint);
  }

  void _drawFloatingDot(
      Canvas canvas, double x, double y, double r, Color color) {
    final paint = Paint()..color = color.withOpacity(0.6);
    canvas.drawCircle(Offset(x, y), r, paint);
  }

  void _drawOrb(Canvas canvas, double x, double y, double r, Color color) {
    // Outer glow
    final glowPaint = Paint()
      ..color = color.withOpacity(0.15)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawCircle(Offset(x, y), r + 4, glowPaint);

    // Gradient orb
    final orbPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withOpacity(0.9),
          color,
        ],
        center: const Alignment(-0.3, -0.3),
      ).createShader(Rect.fromCircle(center: Offset(x, y), radius: r));
    canvas.drawCircle(Offset(x, y), r, orbPaint);

    // Highlight
    final highlightPaint = Paint()..color = Colors.white.withOpacity(0.45);
    canvas.drawCircle(Offset(x - r * 0.3, y - r * 0.3), r * 0.3, highlightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
