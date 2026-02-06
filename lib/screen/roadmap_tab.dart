import 'package:flutter/material.dart';

class RoadmapTab extends StatelessWidget {
  const RoadmapTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            const Text(
              '성장 로드맵',
              style: TextStyle(
                color: Color(0xFF0D0D0D),
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.6,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'AI가 설계한 맞춤 성장 경로',
              style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 14),
            ),
            const SizedBox(height: 40),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F0FF),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Icon(Icons.route_rounded,
                          color: Color(0xFF5B5FC7), size: 36),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      '로드맵을 준비 중이에요',
                      style: TextStyle(
                        color: Color(0xFF3A3A3A),
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '대시보드에서 분석이 완료되면\n맞춤 로드맵이 자동 생성됩니다.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF9A9A9A),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}