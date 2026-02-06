import 'package:flutter/material.dart';
import '../vo/mentor_mentee_profile_data.dart';
import 'mentor_mentee_search.dart';
import 'chat_room_detail.dart';

class ListTab extends StatelessWidget {
  final bool isMentor;
  const ListTab({super.key, required this.isMentor});

  @override
  Widget build(BuildContext context) {
    return isMentor ? _MentorViewTab() : _MenteeViewTab();
  }
}

// ═══════════════════════════════════════════════════════
// MENTEE sees this: Mentor recommendation tab
// ═══════════════════════════════════════════════════════
class _MenteeViewTab extends StatelessWidget {
  void _goSearch(BuildContext ctx) {
    Navigator.push(ctx,
        MaterialPageRoute(builder: (_) => const MentorMenteeSearch(isMentor: false)));
  }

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
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('2025.02',
                          style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 13)),
                      SizedBox(height: 6),
                      Text('나의 핵심 키워드 매칭 멘토',
                          style: TextStyle(
                              color: Color(0xFF0D0D0D),
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6)),
                    ],
                  ),
                ),
                _FilterButton(),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── Keyword analysis banner ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('포트폴리오 기반 키워드 분석',
                          style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 12.5)),
                      SizedBox(height: 4),
                      Text('최근에 업로드한 포트폴리오와\n가장 유사한 멘토 프로필이에요.',
                          style: TextStyle(
                              color: Color(0xFF0D0D0D),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              height: 1.45)),
                    ],
                  ),
                ),
                _OutlinedChip(icon: Icons.description_outlined, label: '포트폴리오 보기'),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ═══ Horizontal mentor match cards (dark) ═══
          SizedBox(
            height: 310,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: dummyMentors.length.clamp(0, 5),
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (_, i) => _MentorMatchCard(mentor: dummyMentors[i]),
            ),
          ),
          const SizedBox(height: 32),

          // ═══ "이런 멘토는 어때요?" ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('이런 멘토는 어때요?',
                          style: TextStyle(
                              color: Color(0xFF0D0D0D),
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4)),
                      SizedBox(height: 4),
                      Text('당신과 비슷한 멘티들이 선택한 추천 멘토',
                          style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 13)),
                    ],
                  ),
                ),
                _MoreButton(onTap: () => _goSearch(context)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Vertical mentor list
          ...List.generate(
            dummyMentors.length.clamp(0, 5),
                (i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
              child: _MentorTile(mentor: dummyMentors[i]),
            ),
          ),
          const SizedBox(height: 20),

          // ═══ Bottom CTA ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => _goSearch(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A1A2E),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('키워드 다시 분석',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.tune_rounded, color: Colors.white, size: 22),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
// MENTOR sees this: Mentee recommendation tab
// ═══════════════════════════════════════════════════════
class _MentorViewTab extends StatelessWidget {
  void _goSearch(BuildContext ctx) {
    Navigator.push(ctx,
        MaterialPageRoute(builder: (_) => const MentorMenteeSearch(isMentor: true)));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: MediaQuery.of(context).padding.top + 16),

          // ── Header bar ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF5B5FC7).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.people_rounded,
                      color: Color(0xFF5B5FC7), size: 20),
                ),
                const SizedBox(width: 10),
                const Text('멘토 매칭',
                    style: TextStyle(
                        color: Color(0xFF0D0D0D),
                        fontSize: 17,
                        fontWeight: FontWeight.w700)),
                const Spacer(),
                GestureDetector(
                  onTap: () => _goSearch(context),
                  child: const Icon(Icons.tune_rounded,
                      color: Color(0xFF5A5A5A), size: 22),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Subtitle + badge ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('나의 전문 분야와 잘 맞는 멘티들을 모았어요',
                    style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 13)),
                const SizedBox(height: 4),
                const Text('나의 전문분야가 필요한 멘티',
                    style: TextStyle(
                        color: Color(0xFF0D0D0D),
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5B5FC7).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8, height: 8,
                        decoration: const BoxDecoration(
                            color: Color(0xFF5B5FC7), shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 6),
                      const Text('전문 분야 기반 추천',
                          style: TextStyle(
                              color: Color(0xFF5B5FC7),
                              fontSize: 13,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text('기술 스택 일치도가 높은 멘티 5명을 먼저 보여드려요.',
                    style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 13, height: 1.45)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ═══ Horizontal mentee cards ═══
          SizedBox(
            height: 300,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: dummyMentees.length.clamp(0, 5),
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (_, i) => _MenteeMatchCard(mentee: dummyMentees[i]),
            ),
          ),
          const SizedBox(height: 32),

          // ═══ "성장이 기대되는 멘티" ═══
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('성장이 기대되는 멘티',
                          style: TextStyle(
                              color: Color(0xFF0D0D0D),
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4)),
                      SizedBox(height: 4),
                      Text('랜덤 추천 멘티 5명을 살펴보고, 장기 성장 가능성을 확인해 보세요.',
                          style: TextStyle(
                              color: Color(0xFF8A8A8A), fontSize: 13, height: 1.4)),
                    ],
                  ),
                ),
                _MoreButton(onTap: () => _goSearch(context)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          ...List.generate(
            dummyMentees.length.clamp(0, 5),
                (i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
              child: _MenteeTile(mentee: dummyMentees[i]),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
// Shared small widgets
// ═══════════════════════════════════════════════════════

class _FilterButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(12)),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.tune_rounded, color: Colors.white, size: 18),
          SizedBox(width: 6),
          Text('필터',
              style: TextStyle(
                  color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _MoreButton extends StatelessWidget {
  final VoidCallback onTap;
  const _MoreButton({required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD0D0D0)),
            borderRadius: BorderRadius.circular(10)),
        child: const Text('더보기',
            style: TextStyle(
                color: Color(0xFF3A3A3A), fontSize: 13, fontWeight: FontWeight.w600)),
      ),
    );
  }
}

class _OutlinedChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _OutlinedChip({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFD0D0D0)),
          borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFF5A5A5A)),
          const SizedBox(width: 6),
          Text(label,
              style: const TextStyle(
                  color: Color(0xFF3A3A3A), fontSize: 12.5, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
// Mentor Match Card (dark, horizontal) — mentee view
// ═══════════════════════════════════════════════════════
class _MentorMatchCard extends StatelessWidget {
  final MentorProfile mentor;
  const _MentorMatchCard({required this.mentor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(22)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            CircleAvatar(
                radius: 26,
                backgroundColor: Colors.white.withOpacity(0.1),
                child: const Icon(Icons.person, color: Colors.white54, size: 28)),
            const Spacer(),
            if (mentor.matchPercent > 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: const Color(0xFF5B5FC7), borderRadius: BorderRadius.circular(14)),
                child: const Text('더보기 >',
                    style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
              ),
          ]),
          const SizedBox(height: 14),
          Text('${mentor.title} · ${mentor.name}',
              style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('${mentor.company} · ${mentor.title}',
              style: const TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: mentor.skills
                .map((s) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF5B5FC7)),
                  borderRadius: BorderRadius.circular(8)),
              child: Text(s,
                  style: const TextStyle(
                      color: Color(0xFF9B9FFA), fontSize: 12, fontWeight: FontWeight.w500)),
            ))
                .toList(),
          ),
          const Spacer(),
          // Match percent — left aligned
          if (mentor.matchPercent > 0)
            Text('키워드 매칭 ${mentor.matchPercent}%',
                style: const TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 10),
          // Action button — right aligned
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatRoomDetail(peerName: mentor.name),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                    color: const Color(0xFF5B5FC7), borderRadius: BorderRadius.circular(10)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.chat_bubble_outline_rounded, color: Colors.white, size: 14),
                  const SizedBox(width: 5),
                  Text(mentor.actionLabel,
                      style: const TextStyle(
                          color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                ]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
// Mentor Tile (vertical) — mentee view
// ═══════════════════════════════════════════════════════
class _MentorTile extends StatelessWidget {
  final MentorProfile mentor;
  const _MentorTile({required this.mentor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: const Color(0xFFF8F8FA),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFEEEEF0))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFF5B5FC7).withOpacity(0.1),
              child: const Icon(Icons.person, color: Color(0xFF5B5FC7), size: 24)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${mentor.title} · ${mentor.name}',
                  style: const TextStyle(
                      color: Color(0xFF1A1A2E), fontSize: 15, fontWeight: FontWeight.w700)),
              const SizedBox(height: 3),
              Text('${mentor.company} · ${mentor.title}',
                  style: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 12.5)),
            ]),
          ),
          Text(mentor.badge,
              style: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          ...mentor.skills.take(2).map((s) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                  color: const Color(0xFFEEEEF0), borderRadius: BorderRadius.circular(8)),
              child: Text(s,
                  style: const TextStyle(
                      color: Color(0xFF5A5A5A), fontSize: 12, fontWeight: FontWeight.w500)),
            ),
          )),
          const Spacer(),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatRoomDetail(peerName: mentor.name),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(10)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.chat_bubble_outline_rounded, color: Colors.white, size: 14),
                const SizedBox(width: 5),
                Text(mentor.actionLabel,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        ]),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════
// Mentee Match Card (horizontal) — mentor view
// ═══════════════════════════════════════════════════════
class _MenteeMatchCard extends StatelessWidget {
  final MenteeProfile mentee;
  const _MenteeMatchCard({required this.mentee});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: const Color(0xFFF8F8FA),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFEEEEF0))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
                color: const Color(0xFF5B5FC7).withOpacity(0.12),
                borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.person_outline_rounded, color: Color(0xFF5B5FC7), size: 24),
          ),
          const Spacer(),
          const Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('스택 일치율', style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 11)),
            Text('92%',
                style: TextStyle(color: Color(0xFF2E3192), fontSize: 18, fontWeight: FontWeight.w800)),
          ]),
        ]),
        const SizedBox(height: 12),
        Text('${mentee.name} · ${mentee.subtitle}',
            style: const TextStyle(color: Color(0xFF0D0D0D), fontSize: 15, fontWeight: FontWeight.w700)),
        const SizedBox(height: 3),
        Text(mentee.desc, style: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 12.5)),
        const SizedBox(height: 8),
        const Text('핵심 키워드', style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 11)),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: mentee.skills
              .map((s) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF5B5FC7)),
                borderRadius: BorderRadius.circular(8)),
            child: Text(s,
                style: const TextStyle(
                    color: Color(0xFF5B5FC7), fontSize: 12, fontWeight: FontWeight.w500)),
          ))
              .toList(),
        ),
        const Spacer(),
        Row(children: [
          const Text('더보기',
              style: TextStyle(
                  color: Color(0xFF5B5FC7), fontSize: 13, fontWeight: FontWeight.w600)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
                color: const Color(0xFF2E3192), borderRadius: BorderRadius.circular(10)),
            child: const Text('멘티 상세 보기',
                style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ]),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════
// Mentee Tile (vertical) — mentor view
// ═══════════════════════════════════════════════════════
class _MenteeTile extends StatelessWidget {
  final MenteeProfile mentee;
  const _MenteeTile({required this.mentee});

  Color get _c {
    switch (mentee.growthLevel) {
      case '상':
        return const Color(0xFF2E3192);
      case '중상':
        return const Color(0xFF5B5FC7);
      default:
        return const Color(0xFF8A8A8A);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: const Color(0xFFF8F8FA),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFEEEEF0))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
                color: _c.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.person_outline_rounded, color: _c, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${mentee.name} · ${mentee.subtitle}',
                  style: const TextStyle(
                      color: Color(0xFF1A1A2E), fontSize: 15, fontWeight: FontWeight.w700)),
              const SizedBox(height: 3),
              Text(mentee.desc,
                  style: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 12.5)),
            ]),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('성장 가능성', style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 11)),
            Text(mentee.growthLevel,
                style: TextStyle(color: _c, fontSize: 16, fontWeight: FontWeight.w800)),
          ]),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          ...mentee.skills.take(2).map((s) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                  color: const Color(0xFFEEEEF0), borderRadius: BorderRadius.circular(8)),
              child: Text(s,
                  style: const TextStyle(
                      color: Color(0xFF5A5A5A), fontSize: 12, fontWeight: FontWeight.w500)),
            ),
          )),
          const Spacer(),
          Text('프로필',
              style: TextStyle(
                  color: const Color(0xFF5B5FC7),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  decorationColor: const Color(0xFF5B5FC7))),
        ]),
      ]),
    );
  }
}