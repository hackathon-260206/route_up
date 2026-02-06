import 'package:flutter/material.dart';
import 'shared_widgets.dart';

class DashboardMentorTab extends StatelessWidget {
  final String userName;
  const DashboardMentorTab({super.key, required this.userName});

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
                      const Text('2025.02',
                          style: TextStyle(
                              color: Color(0xFF8A8A8A), fontSize: 13)),
                      const SizedBox(height: 6),
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            color: Color(0xFF0D0D0D),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                            fontFamily: 'Pretendard',
                          ),
                          children: [
                            const TextSpan(text: '안녕하세요 '),
                            TextSpan(
                              text: '$userName 멘토',
                              style:
                              const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const TextSpan(text: '님,'),
                          ],
                        ),
                      ),
                      const Text('오늘의 멘토링 현황입니다',
                          style: TextStyle(
                            color: Color(0xFF0D0D0D),
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.6,
                          )),
                    ],
                  ),
                ),
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF5B5FC7), Color(0xFF2E3192)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.work_outline_rounded,
                      color: Colors.white, size: 28),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ═══ Today's Mentoring Card (dark) ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildTodayCard(),
          ),

          const SizedBox(height: 16),

          // ═══ Stats Row ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Expanded(child: _buildStatCard('누적 멘토링 횟수', '128',
                    '🏅 상위 5% 활동 멘토', const Color(0xFF2E3192), const Color(0xFF4EC6FB))),
                const SizedBox(width: 14),
                Expanded(child: _buildStatCard('멘티 만족도', '4.9',
                    '⭐ 최근 50개 리뷰 기준', const Color(0xFF34C759), const Color(0xFFFFD54F))),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ═══ Quality Index ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildQualityBadge(),
          ),

          const SizedBox(height: 28),

          // ═══ New Mentees — Matching requests ═══
          const SectionHeader(
            title: '나를 기다리는 새로운 멘티',
            subtitle: '전문 분야와 잘 맞는 최신 매칭 요청이에요',
            trailing: '전체 보기 >',
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                _buildMenteeRequestCard(
                  name: '김민서',
                  badge: '신규',
                  badgeColor: const Color(0xFF34C759),
                  date: '2025.02',
                  desc: '커리어 전환 · UX 디자인 분야 포트폴리오 피드백이 필요해요.',
                  tags: ['UX 디자인', '포트폴리오'],
                  actionLabel: '요청 보기 →',
                ),
                const SizedBox(height: 14),
                _buildMenteeRequestCard(
                  name: '이준호',
                  badge: '추천 매칭',
                  badgeColor: const Color(0xFF5B5FC7),
                  date: '2025.02',
                  desc: '스타트업에서 프로덕트 기획자로 성장하기 위한 로드맵이 궁금합니다.',
                  tags: ['프로덕트 기획', '커리어 전략'],
                  actionLabel: '일정 제안 📅',
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // ═══ Recommended Mentees — Horizontal ═══
          const SectionHeader(
            title: '나의 전문분야가 필요한 멘티',
            subtitle: '매칭 가능성이 높은 멘티 추천',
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
                name: _menteeNames[i],
                tag: _menteeTags[i],
                desc: _menteeDescs[i],
                badgeColor: _menteeColors[i],
              ),
            ),
          ),

          const SizedBox(height: 28),

          // ═══ Time Setting CTA ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7FB),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFEEEEF0)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('새로운 멘티를 더 받아볼까요?',
                            style: TextStyle(
                                color: Color(0xFF0D0D0D),
                                fontSize: 15,
                                fontWeight: FontWeight.w700)),
                        SizedBox(height: 4),
                        Text('공개 가능한 시간대를 업데이트하면 추천 매칭이 늘어나요.',
                            style: TextStyle(
                                color: Color(0xFF8A8A8A), fontSize: 12.5, height: 1.4)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFD0D0D0)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text('가능 시간\n설정',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Color(0xFF3A3A3A),
                                fontSize: 12,
                                fontWeight: FontWeight.w600)),
                        SizedBox(width: 6),
                        Icon(Icons.tune_rounded,
                            size: 18, color: Color(0xFF5A5A5A)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  // ── Today's mentoring (dark card) ──
  Widget _buildTodayCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('오늘 예정된 멘토링',
                    style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w500)),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF5B5FC7).withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('이번 주 +2건',
                    style: TextStyle(
                        color: Color(0xFF9B9FFA),
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Text('3',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 44,
                      fontWeight: FontWeight.w800,
                      height: 1)),
              Text('건',
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                      fontWeight: FontWeight.w500)),
              Spacer(),
              Icon(Icons.access_time_rounded,
                  color: Colors.white54, size: 16),
              SizedBox(width: 4),
              Text('다음 일정까지 2시간',
                  style: TextStyle(
                      color: Colors.white54,
                      fontSize: 13,
                      fontWeight: FontWeight.w400)),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _miniStat('확정', '2'),
              const SizedBox(width: 10),
              _miniStat('대기중', '1'),
              const SizedBox(width: 10),
              _miniStat('완료', '12'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniStat(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    color: Colors.white54, fontSize: 12)),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }

  // ── Stat cards ──
  Widget _buildStatCard(
      String label, String value, String sub, Color dark, Color light) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  color: Colors.white60, fontSize: 13)),
          const SizedBox(height: 12),
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [dark, light]),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 10),
          Text(sub,
              style: const TextStyle(
                  color: Colors.white54, fontSize: 11.5, height: 1.4)),
        ],
      ),
    );
  }

  // ── Quality badge ──
  Widget _buildQualityBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FFF4),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD0F0D8)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFF34C759).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.insert_chart_outlined_rounded,
                color: Color(0xFF34C759), size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('멘토링 품질 지수',
                    style: TextStyle(
                        color: Color(0xFF7A7A7A),
                        fontSize: 12.5)),
                SizedBox(height: 2),
                Text('안정적으로 유지 중',
                    style: TextStyle(
                        color: Color(0xFF1A1A2E),
                        fontSize: 15,
                        fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Text('A+',
                  style: TextStyle(
                      color: Color(0xFF1A1A2E),
                      fontSize: 20,
                      fontWeight: FontWeight.w800)),
              Text('이번 달 +3pt',
                  style: TextStyle(
                      color: Color(0xFF34C759),
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  // ── Mentee request card ──
  Widget _buildMenteeRequestCard({
    required String name,
    required String badge,
    required Color badgeColor,
    required String date,
    required String desc,
    required List<String> tags,
    required String actionLabel,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FA),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEEEEF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar placeholder
              CircleAvatar(
                radius: 22,
                backgroundColor: badgeColor.withOpacity(0.15),
                child: Icon(Icons.person, color: badgeColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(name,
                            style: const TextStyle(
                                color: Color(0xFF1A1A2E),
                                fontSize: 16,
                                fontWeight: FontWeight.w700)),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: badgeColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(badge,
                              style: TextStyle(
                                  color: badgeColor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(desc,
                        style: const TextStyle(
                            color: Color(0xFF8A8A8A),
                            fontSize: 13,
                            height: 1.4)),
                  ],
                ),
              ),
              Text(date,
                  style: const TextStyle(
                      color: Color(0xFFAAAAAA), fontSize: 12)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              ...tags.map((t) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEEEF0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(t,
                      style: const TextStyle(
                          color: Color(0xFF5A5A5A),
                          fontSize: 12,
                          fontWeight: FontWeight.w500)),
                ),
              )),
              const Spacer(),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(actionLabel,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Sample data ──
  static const _menteeNames = ['박수현', '정다은', '김태준', '이서연', '오민석'];
  static const _menteeTags = ['PM 전환', 'UX 리서치', '백엔드', '데이터 분석', '마케팅'];
  static const _menteeDescs = [
    '개발자 → PM 전환 희망',
    'UX 리서치 포트폴리오 리뷰',
    '신입 백엔드 로드맵',
    '비전공 데이터 분석 입문',
    '그로스 마케팅 커리어',
  ];
  static const _menteeColors = [
    Color(0xFF5B5FC7),
    Color(0xFFFF6B8A),
    Color(0xFF34C759),
    Color(0xFF4EC6FB),
    Color(0xFFFF9500),
  ];
}