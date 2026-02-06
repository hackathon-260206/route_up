import 'package:flutter/material.dart';
import 'shared_widgets.dart';

class DashboardMenteeTab extends StatelessWidget {
  final String userName;
  const DashboardMenteeTab({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: MediaQuery.of(context).padding.top + 16),

          // ── Header ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '2025.02 · 맞춤 분석 리포트',
                        style: TextStyle(
                          color: const Color(0xFF8A8A8A),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            color: Color(0xFF0D0D0D),
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            height: 1.35,
                            letterSpacing: -0.8,
                            fontFamily: 'Pretendard',
                          ),
                          children: [
                            const TextSpan(text: '반가워요 '),
                            TextSpan(
                              text: userName,
                              style: const TextStyle(
                                color: Color(0xFF5B5FC7),
                              ),
                            ),
                            const TextSpan(text: '님!\n오늘의 합격 로드맵이에요'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // 3D icon
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4EC6FB), Color(0xFF2E3192)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.bar_chart_rounded,
                      color: Colors.white, size: 28),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ═══ AI Portfolio Analysis Card ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildPortfolioCard(),
          ),

          const SizedBox(height: 20),

          // ═══ Roadmap Card ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildRoadmapCard(),
          ),

          const SizedBox(height: 28),

          // ═══ Skills Gap Section ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildSkillsGapSection(),
          ),

          const SizedBox(height: 28),

          // ═══ Recommended Mentors — Horizontal Scroll ═══
          const SectionHeader(
            title: '나의 핵심 키워드 매칭 멘토',
            subtitle: '당신의 목표에 딱 맞는 멘토를 찾았어요',
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: 5,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (_, i) => PersonCard(
                name: _mentorNames[i],
                tag: _mentorTags[i],
                desc: _mentorDescs[i],
                badgeColor: _mentorColors[i],
              ),
            ),
          ),

          const SizedBox(height: 32),

          // ═══ Random Mentors — Vertical List ═══
          const SectionHeader(
            title: '이런 멘토는 어때요?',
            subtitle: '관심 분야 기반 추천',
            trailing: '더보기',
          ),
          const SizedBox(height: 14),
          ...List.generate(
            5,
                (i) => Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
              child: PersonListTile(
                name: _randomNames[i],
                tag: _randomTags[i],
                desc: _randomDescs[i],
                badgeColor: _randomColors[i],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ═══ Next Step CTA ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildNextStepCTA(),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  // ── Portfolio analysis card ──
  Widget _buildPortfolioCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7FB),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFEEEEF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'AI 포트폴리오 분석',
            style: TextStyle(
              color: const Color(0xFF5B5FC7),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            '나의 취업 가능성',
            style: TextStyle(
              color: Color(0xFF0D0D0D),
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Score
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          '78',
                          style: TextStyle(
                            color: Color(0xFF0D0D0D),
                            fontSize: 48,
                            fontWeight: FontWeight.w800,
                            height: 1,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 6),
                          child: Text(
                            '%',
                            style: TextStyle(
                              color: Color(0xFF0D0D0D),
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFF34C759).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '상위 12%',
                            style: TextStyle(
                              color: Color(0xFF34C759),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '유사 포지션 지원자 중 상위권이에요.\n직무 경험 스토리텔링을 보완하면 더 좋아져요.',
                      style: TextStyle(
                        color: const Color(0xFF7A7A7A),
                        fontSize: 12.5,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              // AI icon badge
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.auto_awesome,
                        color: const Color(0xFF4EC6FB), size: 28),
                    const SizedBox(height: 2),
                    const Text(
                      'AI 분석 지수',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          // Progress bar
          Row(
            children: [
              const Text(
                '전체 경쟁도 대비',
                style: TextStyle(
                  color: Color(0xFF7A7A7A),
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              const Text(
                '78 / 100',
                style: TextStyle(
                  color: Color(0xFF3A3A3A),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.78,
              minHeight: 8,
              backgroundColor: const Color(0xFFE0E0E0),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF2E3192)),
            ),
          ),
          const SizedBox(height: 16),
          // Tags
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left group: 핵심 강점 label + chips below
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF34C759),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        '핵심 강점',
                        style: TextStyle(
                            color: Color(0xFF3A3A3A),
                            fontSize: 13,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _chip('프로덕트 이해도'),
                      const SizedBox(width: 8),
                      _chip('문제 해결 과정'),
                    ],
                  ),
                ],
              ),
              // Right: CTA button
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E3192),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '상세 리포트 보기',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFEEEEF0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
            color: Color(0xFF5A5A5A), fontSize: 11, fontWeight: FontWeight.w500),
      ),
    );
  }

  // ── Roadmap card ──
  Widget _buildRoadmapCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7FB),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFEEEEF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '합격까지 예상 로드맵',
                      style: TextStyle(
                        color: Color(0xFF0D0D0D),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '현재 단계에서 3가지를 보완해 보세요',
                      style: TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '로드맵 · 2025.02',
                style: TextStyle(
                  color: const Color(0xFF8A8A8A),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _roadmapItem(Icons.description_outlined, '포트폴리오 구조',
              '기본 구조는 잘 잡혀 있어요', '완료', const Color(0xFF34C759)),
          const SizedBox(height: 14),
          _roadmapItem(Icons.stacked_line_chart_rounded, '케이스 스터디 깊이',
              '의사결정 근거를 좀 더 구체적으로', '진행 중', const Color(0xFF5B5FC7)),
          const SizedBox(height: 14),
          _roadmapItem(Icons.groups_outlined, '협업 경험 스토리',
              '역할과 기여도를 명확히 보여주세요', '추천', const Color(0xFFFF9500)),
        ],
      ),
    );
  }

  Widget _roadmapItem(
      IconData icon, String title, String sub, String status, Color color) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: color),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: Color(0xFF1A1A2E),
                      fontSize: 14,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text(sub,
                  style: const TextStyle(
                      color: Color(0xFF9A9A9A), fontSize: 12)),
            ],
          ),
        ),
        Text(
          status,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ── Skills gap section ──
  Widget _buildSkillsGapSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('지금 바로 보완할 점',
                      style: TextStyle(
                          color: Color(0xFF0D0D0D),
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4)),
                  SizedBox(height: 4),
                  Text('AI가 포트폴리오에서 찾은 부족한 기술 스택이에요',
                      style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 13)),
                ],
              ),
            ),
            Text('우선순위 정렬',
                style: TextStyle(
                    color: const Color(0xFF5B5FC7),
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 16),
        _skillCard('대용량 트래픽 처리', '실무 사례가 거의 드러나지 않아요', '우선순위 1',
            const Color(0xFF2E3192), Icons.cloud_queue_rounded),
        const SizedBox(height: 10),
        _skillCard('시스템 설계·아키텍처', '데이터 흐름 다이어그램 추가 필요', '우선순위 2',
            const Color(0xFF5B5FC7), Icons.account_tree_rounded),
        const SizedBox(height: 10),
        _skillCard('성능·최적화 지표', '전·후 비교 수치를 구체화해 보세요', '우선순위 3',
            const Color(0xFF7B7FE8), Icons.speed_rounded),
        const SizedBox(height: 14),
        // Memo CTA
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F7FB),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFEEEEF0)),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8E8EC),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.add, color: Color(0xFF9A9A9A), size: 20),
              ),
              const SizedBox(width: 12),
              const Text('직접 추가할 보완점',
                  style: TextStyle(
                      color: Color(0xFF5A5A5A),
                      fontSize: 14,
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A2E),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text('메모로 기록하기',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _skillCard(
      String title, String desc, String priority, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        color: const Color(0xFF1A1A2E),
                        fontSize: 14,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(desc,
                    style: const TextStyle(
                        color: Color(0xFF8A8A8A), fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(priority,
                style: TextStyle(
                    color: color, fontSize: 11, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  // ── Next step CTA ──
  Widget _buildNextStepCTA() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('다음 단계',
                    style: TextStyle(
                        color: const Color(0xFF5B5FC7),
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                const Text('부족한 기술 스택을 기준으로\n로드맵을 자동 생성할까요?',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        height: 1.45)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('로드맵 만들기',
                style: TextStyle(
                    color: Color(0xFF1A1A2E),
                    fontSize: 13,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  // ── Sample data ──
  static const _mentorNames = ['김서윤 멘토', '박준혁 멘토', '이하린 멘토', '최동원 멘토', '정수진 멘토'];
  static const _mentorTags = ['UX 디자인', '백엔드', '프로덕트', 'AI/ML', '프론트엔드'];
  static const _mentorDescs = [
    '네이버 시니어 디자이너',
    '카카오 백엔드 리드',
    '토스 PM 5년차',
    'SK AI 연구원',
    '라인 프론트 개발',
  ];
  static const _mentorColors = [
    Color(0xFF5B5FC7),
    Color(0xFF34C759),
    Color(0xFFFF9500),
    Color(0xFF2E3192),
    Color(0xFFFF6B8A),
  ];

  static const _randomNames = ['강민재', '윤서현', '조영훈', '한지우', '배성민'];
  static const _randomTags = ['커리어 전환', '포트폴리오', '면접 코칭', '기술 스택', '이력서'];
  static const _randomDescs = [
    '데이터 분석 → PM 전환 성공 멘토',
    '디자인 포트폴리오 전문 리뷰어',
    '대기업 면접 코칭 100회+',
    'Full-stack 기술 로드맵 전문',
    'ATS 최적화 이력서 전문가',
  ];
  static const _randomColors = [
    Color(0xFF4EC6FB),
    Color(0xFFFF6B8A),
    Color(0xFF34C759),
    Color(0xFF5B5FC7),
    Color(0xFFFF9500),
  ];
}