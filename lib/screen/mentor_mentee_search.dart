import 'package:flutter/material.dart';
import '../vo/mentor_mentee_profile_data.dart';

class MentorMenteeSearch extends StatefulWidget {
  /// If true, the logged-in user is a mentor → show mentee list.
  /// If false, the logged-in user is a mentee → show mentor list.
  final bool isMentor;
  const MentorMenteeSearch({super.key, required this.isMentor});

  @override
  State<MentorMenteeSearch> createState() => _MentorMenteeSearchState();
}

class _MentorMenteeSearchState extends State<MentorMenteeSearch> {
  final _searchCtrl = TextEditingController();
  String _query = '';
  String _filterRole = '전체'; // '전체', '멘토', '멘티'
  String _sortBy = '최신순';

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(() {
      setState(() => _query = _searchCtrl.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // ── Filtered data ──
  List<MentorProfile> get _filteredMentors {
    if (_query.isEmpty) return dummyMentors;
    return dummyMentors.where((m) {
      final hay =
      '${m.name} ${m.title} ${m.company} ${m.skills.join(' ')}'.toLowerCase();
      return hay.contains(_query);
    }).toList();
  }

  List<MenteeProfile> get _filteredMentees {
    if (_query.isEmpty) return dummyMentees;
    return dummyMentees.where((m) {
      final hay =
      '${m.name} ${m.subtitle} ${m.desc} ${m.skills.join(' ')}'.toLowerCase();
      return hay.contains(_query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final showMentors = !widget.isMentor; // mentee sees mentors
    final totalCount =
    showMentors ? _filteredMentors.length : _filteredMentees.length;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF1A1A2E),
        child: const Icon(Icons.tune_rounded, color: Colors.white),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Header ──
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 16,
                left: 24,
                right: 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top bar
                  Row(
                    children: [
                      // Initials badge
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF5B5FC7).withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const Text('SR',
                            style: TextStyle(
                                color: Color(0xFF5B5FC7),
                                fontSize: 14,
                                fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('2025.02',
                              style: TextStyle(
                                  color: Color(0xFF8A8A8A), fontSize: 11)),
                          const Text('멘토 · 멘티 탐색',
                              style: TextStyle(
                                  color: Color(0xFF0D0D0D),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.notifications_none_rounded,
                            color: Color(0xFF5A5A5A)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Title
                  Row(
                    children: [
                      const Text('키워드로 검색해보세요',
                          style: TextStyle(
                              color: Color(0xFF0D0D0D),
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4)),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {},
                        child: const Text('고급 필터',
                            style: TextStyle(
                                color: Color(0xFF5B5FC7),
                                fontSize: 14,
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // ═══ Search bar ═══
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F7FB),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE8E8EC)),
                    ),
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 14),
                          child: Icon(Icons.search_rounded,
                              color: Color(0xFFAAAAAA), size: 22),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _searchCtrl,
                            style: const TextStyle(
                                color: Color(0xFF0D0D0D), fontSize: 15),
                            cursorColor: const Color(0xFF2E3192),
                            decoration: const InputDecoration(
                              hintText:
                              '예: 프론트엔드, 데이터 분석, Java, UX 멘토...',
                              hintStyle: TextStyle(
                                  color: Color(0xFFBDBDBD), fontSize: 14),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 14),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            margin: const EdgeInsets.only(right: 6),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xFF5B5FC7),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text('추천',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Realtime hint
                  Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                            color: Color(0xFF34C759),
                            shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 6),
                      const Text('입력하는 즉시 결과가 실시간으로 필터링돼요.',
                          style: TextStyle(
                              color: Color(0xFF8A8A8A), fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // ═══ Popular keyword chips ═══
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _keywordChip('🔥 인기 키워드', true),
                        _keywordChip('프론트엔드', false),
                        _keywordChip('커리어 코칭', false),
                        _keywordChip('포트폴리오 리뷰', false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ═══ Result header ═══
                  Row(
                    children: [
                      Text('전체  $totalCount명',
                          style: const TextStyle(
                              color: Color(0xFF5A5A5A),
                              fontSize: 13,
                              fontWeight: FontWeight.w500)),
                      const Spacer(),
                      _sortChip('최신순'),
                      const SizedBox(width: 8),
                      _roleChip('멘토'),
                      const SizedBox(width: 8),
                      _roleChip('멘티'),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),

          // ═══ Results list ═══
          if (showMentors)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (_, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _SearchMentorCard(mentor: _filteredMentors[i]),
                  ),
                  childCount: _filteredMentors.length,
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (_, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _SearchMenteeCard(mentee: _filteredMentees[i]),
                  ),
                  childCount: _filteredMentees.length,
                ),
              ),
            ),

          // Loading shimmer placeholder
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Column(
                children: [
                  const Text('더 많은 멘토 · 멘티 불러오는 중',
                      style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 13)),
                  const SizedBox(height: 12),
                  ...List.generate(
                      2,
                          (_) => Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        height: 90,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F3F6),
                          borderRadius: BorderRadius.circular(16),
                        ),
                      )),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: const Color(0xFF5B5FC7).withOpacity(0.4),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('결과 더 불러오는 중...',
                          style: TextStyle(
                              color: Color(0xFFAAAAAA), fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Chips ──
  Widget _keywordChip(String label, bool highlighted) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: highlighted
            ? const Color(0xFF5B5FC7).withOpacity(0.1)
            : const Color(0xFFF3F3F6),
        borderRadius: BorderRadius.circular(20),
        border: highlighted
            ? Border.all(color: const Color(0xFF5B5FC7).withOpacity(0.3))
            : null,
      ),
      child: Text(label,
          style: TextStyle(
              color: highlighted
                  ? const Color(0xFF5B5FC7)
                  : const Color(0xFF5A5A5A),
              fontSize: 13,
              fontWeight: FontWeight.w500)),
    );
  }

  Widget _sortChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label,
          style: const TextStyle(
              color: Color(0xFF3A3A3A),
              fontSize: 12,
              fontWeight: FontWeight.w500)),
    );
  }

  Widget _roleChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD0D0D0)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFCCCCCC), width: 1.5),
            ),
          ),
          const SizedBox(width: 5),
          Text(label,
              style: const TextStyle(
                  color: Color(0xFF5A5A5A),
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
// Search result: Mentor card
// ═══════════════════════════════════════════════════════
class _SearchMentorCard extends StatelessWidget {
  final MentorProfile mentor;
  const _SearchMentorCard({required this.mentor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEEEEF0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xFF5B5FC7).withOpacity(0.1),
                child:
                const Icon(Icons.person, color: Color(0xFF5B5FC7), size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(mentor.name,
                            style: const TextStyle(
                                color: Color(0xFF0D0D0D),
                                fontSize: 16,
                                fontWeight: FontWeight.w700)),
                        const SizedBox(width: 8),
                        if (mentor.skills.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFF5B5FC7).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(mentor.skills.first,
                                style: const TextStyle(
                                    color: Color(0xFF5B5FC7),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text('${mentor.company} · ${mentor.title}',
                        style: const TextStyle(
                            color: Color(0xFF8A8A8A), fontSize: 12.5)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(mentor.badge,
                      style: const TextStyle(
                          color: Color(0xFF8A8A8A), fontSize: 11)),
                  if (mentor.rating > 0) ...[
                    const SizedBox(height: 2),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded,
                            color: Color(0xFFFFD54F), size: 16),
                        const SizedBox(width: 2),
                        Text('${mentor.rating}',
                            style: const TextStyle(
                                color: Color(0xFFFF9500),
                                fontSize: 13,
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Skills
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: mentor.skills
                .map((s) => Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F3F6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(s,
                  style: const TextStyle(
                      color: Color(0xFF3A3A3A),
                      fontSize: 12,
                      fontWeight: FontWeight.w500)),
            ))
                .toList(),
          ),
          const SizedBox(height: 12),

          // Bottom row
          Row(
            children: [
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF5B5FC7).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.person_outline,
                        size: 14, color: Color(0xFF5B5FC7)),
                    const SizedBox(width: 4),
                    const Text('멘토',
                        style: TextStyle(
                            color: Color(0xFF5B5FC7),
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '실무 중심의 코드 리뷰와 커리어 방향성까지 함께...',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: Color(0xFF9A9A9A), fontSize: 12),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.chat_bubble_outline_rounded,
                        color: Colors.white, size: 14),
                    SizedBox(width: 5),
                    Text('대화하기',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
// Search result: Mentee card
// ═══════════════════════════════════════════════════════
class _SearchMenteeCard extends StatelessWidget {
  final MenteeProfile mentee;
  const _SearchMenteeCard({required this.mentee});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEEEEF0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF5B5FC7).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.person_outline_rounded,
                    color: Color(0xFF5B5FC7), size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(mentee.name,
                            style: const TextStyle(
                                color: Color(0xFF0D0D0D),
                                fontSize: 16,
                                fontWeight: FontWeight.w700)),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color:
                            const Color(0xFF34C759).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(mentee.subtitle,
                              style: const TextStyle(
                                  color: Color(0xFF34C759),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(mentee.desc,
                        style: const TextStyle(
                            color: Color(0xFF8A8A8A), fontSize: 12.5)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('성장 가능성',
                      style: TextStyle(
                          color: Color(0xFF8A8A8A), fontSize: 11)),
                  Text(mentee.growthLevel,
                      style: const TextStyle(
                          color: Color(0xFF2E3192),
                          fontSize: 15,
                          fontWeight: FontWeight.w800)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: mentee.skills
                .map((s) => Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F3F6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(s,
                  style: const TextStyle(
                      color: Color(0xFF3A3A3A),
                      fontSize: 12,
                      fontWeight: FontWeight.w500)),
            ))
                .toList(),
          ),
          if (mentee.summary.isNotEmpty) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5B5FC7).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.school_outlined,
                          size: 14, color: Color(0xFF5B5FC7)),
                      SizedBox(width: 4),
                      Text('멘티',
                          style: TextStyle(
                              color: Color(0xFF5B5FC7),
                              fontSize: 11,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(mentee.summary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Color(0xFF9A9A9A), fontSize: 12)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E3192),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('제안하기',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}