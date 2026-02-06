import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../http/api_service.dart';

class ProfileUpdateScreen extends StatefulWidget {
  final String role; // 'mentee' or 'mentor'
  final int userId;
  const ProfileUpdateScreen({super.key, required this.role, this.userId = 0});

  @override
  State<ProfileUpdateScreen> createState() => _ProfileUpdateScreenState();
}

class _ProfileUpdateScreenState extends State<ProfileUpdateScreen> {
  bool get _isMentor => widget.role == 'mentor';

  // ── Shared controllers ──
  final _githubCtrl = TextEditingController();

  // ── Mentee-only controllers ──
  final _universityCtrl = TextEditingController();
  final _techStackCtrl = TextEditingController();
  final _portfolioCtrl = TextEditingController();
  List<String> _techTags = [];

  // ── Mentor-only controllers ──
  final _mentorStackCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _companyCtrl = TextEditingController();
  List<String> _mentorTechTags = [];

  bool _hasChanges = false;
  bool _isLoadingProfile = true;

  // Profile data from API
  String _name = '';
  String _email = '';
  String _gender = '';
  String _birthDate = '';
  int _mentoringCount = 0;

  @override
  void initState() {
    super.initState();
    final listeners = [
      _githubCtrl,
      _universityCtrl,
      _techStackCtrl,
      _portfolioCtrl,
      _mentorStackCtrl,
      _priceCtrl,
      _companyCtrl,
    ];
    for (final c in listeners) {
      c.addListener(_markChanged);
    }
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    if (widget.userId <= 0) {
      setState(() => _isLoadingProfile = false);
      return;
    }

    final result = await ApiService.getProfile(widget.userId);

    if (!mounted) return;

    if (result.isSuccess && result.data != null) {
      final d = result.data!;
      setState(() {
        _name = (d['name'] as String?) ?? '';
        _email = (d['email'] as String?) ?? '';
        _gender = (d['gender'] as String?) == 'MALE' ? '남성' : '여성';
        _birthDate = (d['birth_date'] as String?) ?? '';
        _mentoringCount = (d['mentoring_count'] as int?) ?? 0;

        // Pre-fill editable fields
        _githubCtrl.text = (d['github_url'] as String?) ?? '';

        if (_isMentor) {
          final stack = (d['tech_stack'] as String?) ?? '';
          if (stack.isNotEmpty) {
            _mentorTechTags = stack.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
          }
          final price = d['price'];
          if (price != null) _priceCtrl.text = price.toString();
          _companyCtrl.text = (d['company'] as String?) ?? '';
        }

        _isLoadingProfile = false;
        _hasChanges = false; // reset after pre-fill
      });
    } else {
      setState(() => _isLoadingProfile = false);
    }
  }

  void _markChanged() {
    if (!_hasChanges) setState(() => _hasChanges = true);
  }

  @override
  void dispose() {
    _githubCtrl.dispose();
    _universityCtrl.dispose();
    _techStackCtrl.dispose();
    _portfolioCtrl.dispose();
    _mentorStackCtrl.dispose();
    _priceCtrl.dispose();
    _companyCtrl.dispose();
    super.dispose();
  }

  // ── Validation ──
  bool get _isValid {
    if (_isMentor) {
      return _mentorTechTags.isNotEmpty || _mentorStackCtrl.text.trim().isNotEmpty;
    } else {
      return _portfolioCtrl.text.trim().length >= 10;
    }
  }

  void _addTag(TextEditingController ctrl, List<String> tags) {
    final raw = ctrl.text.trim();
    if (raw.isEmpty) return;
    final newTags = raw.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty);
    setState(() {
      for (final t in newTags) {
        if (!tags.contains(t) && tags.length < 10) tags.add(t);
      }
      ctrl.clear();
      _hasChanges = true;
    });
  }

  void _removeTag(List<String> tags, int index) {
    setState(() {
      tags.removeAt(index);
      _hasChanges = true;
    });
  }

  Future<void> _handleSave() async {
    if (_isMentor) {
      // Collect tech stack from tags + text field
      final stackText = [
        ..._mentorTechTags,
        ..._mentorStackCtrl.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty),
      ].join(', ');

      final price = int.tryParse(_priceCtrl.text.trim()) ?? 0;

      final result = await ApiService.updateMentorProfile(
        techStack: stackText,
        price: price,
        company: _companyCtrl.text.trim(),
        githubUrl: _githubCtrl.text.trim(),
      );

      if (!mounted) return;

      if (result.isSuccess) {
        _showSuccessAndPop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result.message ?? '프로필 수정에 실패했습니다.'),
            backgroundColor: const Color(0xFFFF3B30),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
        );
      }
    } else {
      // Mentee: 아직 API 없음 — 로컬 저장 시뮬레이션
      await Future.delayed(const Duration(milliseconds: 800));
      if (!mounted) return;
      _showSuccessAndPop();
    }
  }

  void _showSuccessAndPop() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
            SizedBox(width: 10),
            Text('수정이 완료되었습니다',
                style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
        backgroundColor: const Color(0xFF2E3192),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        duration: const Duration(seconds: 2),
      ),
    );

    Future.delayed(const Duration(milliseconds: 600), () {
    if (mounted) Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    if (_isLoadingProfile) {
      return const Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF2E3192)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: MediaQuery.of(context).padding.top + 12),

                  // ── Top bar ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back_ios_new_rounded,
                              size: 20, color: Color(0xFF1A1A2E)),
                        ),
                        const Expanded(
                          child: Text('프로필 설정',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Color(0xFF0D0D0D),
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700)),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.help_outline_rounded,
                              size: 22, color: Color(0xFF8A8A8A)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Content ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _isMentor ? _buildMentorForm() : _buildMenteeForm(),
                  ),

                  const SizedBox(height: 24),

                  // ── Footer info ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        Icon(Icons.access_time_rounded,
                            size: 14, color: const Color(0xFFAAAAAA)),
                        const SizedBox(width: 4),
                        const Text('마지막 수정일 · 2025.01',
                            style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 12)),
                        const Spacer(),
                        Icon(Icons.shield_outlined,
                            size: 14, color: const Color(0xFFAAAAAA)),
                        const SizedBox(width: 4),
                        const Text('입력한 정보는 비공개로 안전하게 저장됩니다.',
                            style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 11)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Save hint
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        Container(
                          width: 7, height: 7,
                          decoration: const BoxDecoration(
                              color: Color(0xFF5B5FC7), shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 6),
                        const Expanded(
                          child: Text(
                              "입력한 내용은 '정보 수정하기' 버튼을 눌러야 저장됩니다.",
                              style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
                        ),
                        const Text('자동 저장 꺼짐',
                            style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 12)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // ── Bottom CTA ──
          Container(
            color: Colors.white,
            padding: EdgeInsets.only(
                left: 24, right: 24, bottom: bottomPadding + 16, top: 10),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: (_hasChanges && _isValid) ? _handleSave : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E3192),
                  disabledBackgroundColor: const Color(0xFFE2E3E8),
                  disabledForegroundColor: const Color(0xFFAAAAAA),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.edit_note_rounded,
                        size: 22,
                        color: (_hasChanges && _isValid)
                            ? Colors.white
                            : const Color(0xFFAAAAAA)),
                    const SizedBox(width: 8),
                    Text(
                      '정보 수정하기',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: (_hasChanges && _isValid)
                            ? Colors.white
                            : const Color(0xFFAAAAAA),
                      ),
                    ),
                    if (_hasChanges && _isValid) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.check_rounded, color: Colors.white, size: 20),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  // MENTEE form
  // ═══════════════════════════════════════
  Widget _buildMenteeForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Profile header ──
        Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: const Color(0xFFE8E8EC),
              child: const Icon(Icons.person, color: Color(0xFF8A8A8A), size: 32),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('나의 기본 정보',
                    style: TextStyle(
                        color: Color(0xFF0D0D0D),
                        fontSize: 16,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text('계정에 저장된 정보를 확인하고 수정할 수 있어요.',
                    style: TextStyle(color: const Color(0xFF8A8A8A), fontSize: 13)),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),

        // ── 기본 정보 section ──
        _sectionHeader('기본 정보', trailing: 'users 테이블 연동', trailingIcon: Icons.verified_rounded),
        const SizedBox(height: 4),
        const Text('회원가입 시 입력한 정보를 기반으로 합니다.',
            style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 12.5)),
        const SizedBox(height: 16),

        _readOnlyField('이름', _name, trailing: '읽기 전용'),
        _divider(),
        _readOnlyFieldWithIcon('성별', _gender, Icons.link_rounded),
        _divider(),
        _readOnlyFieldWithIcon('생년월일', _birthDate, Icons.calendar_today_outlined),

        const SizedBox(height: 28),

        // ── 추가 정보 section ──
        _sectionHeader('추가 정보', trailing: '선택 입력', trailingColor: const Color(0xFF5B5FC7)),
        const SizedBox(height: 4),
        const Text('포트폴리오 소개에 함께 노출되는 정보입니다.',
            style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 12.5)),
        const SizedBox(height: 16),

        // University
        _fieldLabel('대학교', hint: '예: OO대학교 컴퓨터공학과'),
        const SizedBox(height: 8),
        _textField(_universityCtrl, '재학 중이거나 졸업한 학교를 입력하세요'),
        const SizedBox(height: 20),

        // Tech stack
        _fieldLabel('기술 스택', hint: '쉼표(,)로 구분하여 입력'),
        const SizedBox(height: 8),
        _textField(_techStackCtrl, '예: React, TypeScript, Node.js, AWS, Figma 등',
            onSubmitted: (_) => _addTag(_techStackCtrl, _techTags)),
        const SizedBox(height: 8),
        _tagWrap(_techTags),
        Row(
          children: [
            const Spacer(),
            Text('최대 10개까지', style: TextStyle(color: const Color(0xFF8A8A8A), fontSize: 11)),
          ],
        ),
        const SizedBox(height: 20),

        // GitHub
        _fieldLabel('깃허브 주소', hint: '선택 입력'),
        const SizedBox(height: 8),
        _iconTextField(Icons.code_rounded, _githubCtrl, 'https://github.com/username'),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(Icons.info_outline_rounded, size: 14, color: const Color(0xFFAAAAAA)),
            const SizedBox(width: 4),
            const Text('깃허브 프로필 또는 대표 레포지토리 주소를 입력하세요.',
                style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 11.5)),
          ],
        ),

        const SizedBox(height: 28),

        // ── Portfolio direct input ──
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('나의 포트폴리오 직접 입력',
                      style: TextStyle(
                          color: Color(0xFF0D0D0D),
                          fontSize: 16,
                          fontWeight: FontWeight.w700)),
                  SizedBox(height: 3),
                  Text('자기소개, 프로젝트 경험, 협업 경험 등을 자유롭게 작성해 주세요.',
                      style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 12.5, height: 1.4)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFF3B30).withOpacity(0.08),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text('필수',
                  style: TextStyle(
                      color: Color(0xFFFF3B30), fontSize: 12, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Rich text area header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: const BoxDecoration(
            color: Color(0xFFF6F7FB),
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14), topRight: Radius.circular(14)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E3192),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('텍스트',
                    style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(width: 10),
              const Text('서술형 포트폴리오',
                  style: TextStyle(color: Color(0xFF5A5A5A), fontSize: 13, fontWeight: FontWeight.w500)),
              const Spacer(),
              _toolbarIcon(Icons.format_bold_rounded),
              _toolbarIcon(Icons.format_italic_rounded),
              _toolbarIcon(Icons.format_list_bulleted_rounded),
            ],
          ),
        ),

        // Multiline text field
        Container(
          decoration: const BoxDecoration(
            color: Color(0xFFF6F7FB),
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(14), bottomRight: Radius.circular(14)),
          ),
          child: TextField(
            controller: _portfolioCtrl,
            maxLines: 10,
            maxLength: 2000,
            style: const TextStyle(color: Color(0xFF0D0D0D), fontSize: 14, height: 1.6),
            cursorColor: const Color(0xFF2E3192),
            decoration: InputDecoration(
              hintText:
              '예시)\n- 간단한 자기소개 (관심 분야, 강점, 목표 등)\n- 주요 프로젝트 경험 (역할, 사용 기술, 성과)\n- 협업 경험 및 커뮤니케이션 스타일\n- 성장 과정과 앞으로의 커리어 방향\n\n지원하고 싶은 포지션과 연관 지어 구체적으로 작성해 주세요.',
              hintStyle: const TextStyle(color: Color(0xFFBDBDBD), fontSize: 13, height: 1.6),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
              counterStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 11),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Icon(Icons.edit_note_rounded, size: 14, color: const Color(0xFFAAAAAA)),
            const SizedBox(width: 4),
            const Text('최소 300자 이상 작성하는 것을 권장합니다.',
                style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 11.5)),
          ],
        ),
      ],
    );
  }

  // ═══════════════════════════════════════
  // MENTOR form
  // ═══════════════════════════════════════
  Widget _buildMentorForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        const Text('프로필',
            style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 13)),
        const SizedBox(height: 4),
        Row(
          children: [
            const Expanded(
              child: Text('전문가 프로필',
                  style: TextStyle(
                      color: Color(0xFF0D0D0D),
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.6)),
            ),
            const Icon(Icons.settings_outlined, color: Color(0xFF5A5A5A), size: 24),
          ],
        ),
        const SizedBox(height: 20),

        // Avatar + basic info
        Row(
          children: [
            CircleAvatar(
              radius: 34,
              backgroundColor: const Color(0xFFE8E8EC),
              child: const Icon(Icons.person, color: Color(0xFF8A8A8A), size: 36),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('기본 정보',
                    style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
                Text(_name,
                    style: const TextStyle(
                        color: Color(0xFF0D0D0D), fontSize: 20, fontWeight: FontWeight.w800)),
              ],
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F0FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('멘토 · 활성',
                  style: TextStyle(
                      color: Color(0xFF5B5FC7), fontSize: 12, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Email (read-only display)
        _fieldLabel('이메일'),
        const SizedBox(height: 8),
        _readOnlyInputBox(_email),
        const SizedBox(height: 16),

        // Name
        _fieldLabel('연락용 이름'),
        const SizedBox(height: 8),
        _readOnlyInputBox(_name),
        const SizedBox(height: 24),

        // ── 추가 정보 ──
        Row(
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('추가 정보',
                    style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 13)),
                SizedBox(height: 2),
                Text('전문가 상세',
                    style: TextStyle(
                        color: Color(0xFF0D0D0D), fontSize: 20, fontWeight: FontWeight.w800)),
              ],
            ),
            const Spacer(),
            const Text('2025.01 기준',
                style: TextStyle(color: Color(0xFF5B5FC7), fontSize: 13, fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 20),

        // Tech stack
        _fieldLabel('전문 기술 스택'),
        const SizedBox(height: 4),
        const Text('예:  React, Node.js, TypeScript, AWS',
            style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
        const SizedBox(height: 8),
        _textField(_mentorStackCtrl, '보유 기술 스택을 쉼표로 구분해 입력하세요',
            onSubmitted: (_) => _addTag(_mentorStackCtrl, _mentorTechTags)),
        const SizedBox(height: 8),
        _tagWrap(_mentorTechTags),
        const SizedBox(height: 20),

        // Price
        Row(
          children: [
            const Text('1회 멘토링 비용',
                style: TextStyle(
                    color: Color(0xFF0D0D0D), fontSize: 14, fontWeight: FontWeight.w600)),
            const Spacer(),
            const Text('VAT 포함 / 1시간 기준',
                style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
          ],
        ),
        const SizedBox(height: 8),
        _suffixTextField(_priceCtrl, '예: 80000', '원', TextInputType.number),
        const SizedBox(height: 20),

        // Company
        _fieldLabel('현재 직장명'),
        const SizedBox(height: 8),
        _textField(_companyCtrl, '현재 재직 중인 회사 또는 조직명을 입력하세요'),
        const SizedBox(height: 20),

        // GitHub
        _fieldLabel('GitHub 주소'),
        const SizedBox(height: 8),
        _iconTextField(Icons.code_rounded, _githubCtrl, 'https://github.com/username'),
        const SizedBox(height: 28),

        // ── 활동 지표 ──
        Row(
          children: [
            const Text('활동 지표',
                style: TextStyle(
                    color: Color(0xFF0D0D0D), fontSize: 20, fontWeight: FontWeight.w800)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFD0D0D0)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('자동 집계',
                  style: TextStyle(
                      color: Color(0xFF5A5A5A), fontSize: 12, fontWeight: FontWeight.w500)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F7FB),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              _statItem('총 멘토링', '128회'),
              _statDivider(),
              _statItem('평균 평점', '4.9'),
              _statDivider(),
              _statItem('응답률', '96%'),
            ],
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════
  // Reusable widgets
  // ═══════════════════════════════════════

  Widget _sectionHeader(String title,
      {String? trailing, IconData? trailingIcon, Color? trailingColor}) {
    return Row(
      children: [
        Text(title,
            style: const TextStyle(
                color: Color(0xFF0D0D0D), fontSize: 15, fontWeight: FontWeight.w700)),
        const Spacer(),
        if (trailing != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: (trailingColor ?? const Color(0xFF34C759)).withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (trailingIcon != null) ...[
                  Icon(trailingIcon,
                      size: 14, color: trailingColor ?? const Color(0xFF34C759)),
                  const SizedBox(width: 4),
                ],
                Text(trailing,
                    style: TextStyle(
                        color: trailingColor ?? const Color(0xFF34C759),
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
      ],
    );
  }

  Widget _fieldLabel(String label, {String? hint}) {
    return Row(
      children: [
        Text(label,
            style: const TextStyle(
                color: Color(0xFF0D0D0D), fontSize: 14, fontWeight: FontWeight.w600)),
        if (hint != null) ...[
          const Spacer(),
          Text(hint, style: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
        ],
      ],
    );
  }

  Widget _readOnlyField(String label, String value, {String? trailing}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
              const SizedBox(height: 4),
              Text(value,
                  style: const TextStyle(
                      color: Color(0xFF0D0D0D), fontSize: 18, fontWeight: FontWeight.w800)),
            ],
          ),
          const Spacer(),
          if (trailing != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFD0D0D0)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(trailing,
                  style: const TextStyle(
                      color: Color(0xFF8A8A8A), fontSize: 12, fontWeight: FontWeight.w500)),
            ),
        ],
      ),
    );
  }

  Widget _readOnlyFieldWithIcon(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
              const SizedBox(height: 4),
              Text(value,
                  style: const TextStyle(
                      color: Color(0xFF0D0D0D), fontSize: 18, fontWeight: FontWeight.w800)),
            ],
          ),
          const Spacer(),
          Icon(icon, color: const Color(0xFFCCCCCC), size: 22),
        ],
      ),
    );
  }

  Widget _readOnlyInputBox(String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7FB),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(value,
          style: const TextStyle(color: Color(0xFF0D0D0D), fontSize: 15)),
    );
  }

  Widget _divider() {
    return const Divider(color: Color(0xFFF0F0F0), height: 1);
  }

  Widget _textField(TextEditingController ctrl, String hint,
      {ValueChanged<String>? onSubmitted}) {
    return TextField(
      controller: ctrl,
      onSubmitted: onSubmitted,
      style: const TextStyle(color: Color(0xFF0D0D0D), fontSize: 15),
      cursorColor: const Color(0xFF2E3192),
      decoration: _inputDeco(hint),
    );
  }

  Widget _suffixTextField(
      TextEditingController ctrl, String hint, String suffix, TextInputType type) {
    return TextField(
      controller: ctrl,
      keyboardType: type,
      inputFormatters:
      type == TextInputType.number ? [FilteringTextInputFormatter.digitsOnly] : null,
      style: const TextStyle(color: Color(0xFF0D0D0D), fontSize: 15),
      cursorColor: const Color(0xFF2E3192),
      decoration: _inputDeco(hint).copyWith(
        suffixText: suffix,
        suffixStyle: const TextStyle(
            color: Color(0xFF5A5A5A), fontSize: 15, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _iconTextField(IconData icon, TextEditingController ctrl, String hint) {
    return TextField(
      controller: ctrl,
      style: const TextStyle(color: Color(0xFF0D0D0D), fontSize: 15),
      cursorColor: const Color(0xFF2E3192),
      decoration: _inputDeco(hint).copyWith(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 14, right: 8),
          child: Icon(icon, size: 20, color: const Color(0xFF8A8A8A)),
        ),
        prefixIconConstraints: const BoxConstraints(minHeight: 20, minWidth: 20),
      ),
    );
  }

  InputDecoration _inputDeco(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFBDBDBD), fontSize: 15),
      filled: true,
      fillColor: const Color(0xFFF6F7FB),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF2E3192), width: 1.5)),
    );
  }

  Widget _tagWrap(List<String> tags) {
    if (tags.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(tags.length, (i) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD0D0D0)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(tags[i],
                  style: const TextStyle(
                      color: Color(0xFF3A3A3A), fontSize: 13, fontWeight: FontWeight.w500)),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: () => _removeTag(tags, i),
                child: const Icon(Icons.close_rounded, size: 16, color: Color(0xFFAAAAAA)),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _toolbarIcon(IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: Icon(icon, size: 20, color: const Color(0xFF8A8A8A)),
    );
  }

  Widget _statItem(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  color: Color(0xFF0D0D0D), fontSize: 20, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }

  Widget _statDivider() {
    return Container(width: 1, height: 36, color: const Color(0xFFE0E0E0));
  }
}