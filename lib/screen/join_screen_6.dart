import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:io' show Platform;
import '../http/api_service.dart';
import '../vo/signup_data.dart';
import 'join_base_scaffold.dart';
import 'main_screen.dart';

class JoinScreen6 extends StatefulWidget {
  final SignupData data;
  const JoinScreen6({super.key, required this.data});

  @override
  State<JoinScreen6> createState() => _JoinScreen6State();
}

class _JoinScreen6State extends State<JoinScreen6> {
  String _selected = '';

  @override
  Widget build(BuildContext context) {
    return JoinBaseScaffold(
      step: 6,
      title: '성별을 입력해주세요',
      subtitle: '선택된 정보는 맞춤형 서비스 제공을 위해 사용돼요.',
      buttonLabel: '가입 완료',
      buttonEnabled: _selected.isNotEmpty,
      bottomHint: '성별을 선택해야 버튼이 활성화됩니다.',
      onNext: () => _handleSignup(),
      body: Column(
        children: [
          const SizedBox(height: 16),
          _GenderCard(
            selected: _selected == 'male',
            avatarColor: const Color(0xFF34C759),
            avatarIcon: Icons.face,
            label: '남성',
            desc: '활동·관심사에 맞는 추천을 받아보세요.',
            onTap: () => setState(() => _selected = 'male'),
          ),
          const SizedBox(height: 14),
          _GenderCard(
            selected: _selected == 'female',
            avatarColor: const Color(0xFFFF6B8A),
            avatarIcon: Icons.face_3,
            label: '여성',
            desc: '선호도에 맞춘 맞춤 콘텐츠를 준비할게요.',
            onTap: () => setState(() => _selected = 'female'),
          ),
        ],
      ),
    );
  }

  bool _isLoading = false;
  int _signupUserId = 0;

  Future<void> _handleSignup() async {
    widget.data.gender = _selected;

    setState(() => _isLoading = true);

    final data = widget.data;
    final result = await ApiService.signup(
      email: data.email,
      password: data.password,
      name: data.name,
      birthDate:
      '${data.birthYear}-${data.birthMonth.padLeft(2, '0')}-${data.birthDay.padLeft(2, '0')}',
      gender: data.gender,
      role: data.role,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result.isSuccess) {
      _signupUserId = (result.data?['id'] as int?) ?? 0;
      _showCompletionDialog(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.message ?? '회원가입에 실패했습니다.'),
          backgroundColor: const Color(0xFFFF3B30),
          behavior: SnackBarBehavior.floating,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      );
    }
  }

  void _showCompletionDialog(BuildContext context) {
    if (Platform.isIOS) {
      _showCupertinoCompletion(context);
    } else {
      _showMaterialCompletion(context);
    }
  }

  // ── iOS: Cupertino style ──
  void _showCupertinoCompletion(BuildContext context) {
    showCupertinoDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => CupertinoAlertDialog(
        title: const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            '가입이 완료되었습니다!',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.4,
            ),
          ),
        ),
        content: const Text(
          'Route:Up과 함께 성장 여정을 시작해보세요.',
          style: TextStyle(fontSize: 13, height: 1.4),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            child: const Text(
              '시작하기',
              style: TextStyle(
                color: Color(0xFF2E3192),
                fontWeight: FontWeight.w600,
              ),
            ),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => MainScreen(
                    role: widget.data.role,
                    userName: widget.data.name,
                    userId: _signupUserId,
                  ),
                ),
                    (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  // ── Android: Material style ──
  void _showMaterialCompletion(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding:
          const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: Color(0xFF2E3192),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded,
                    color: Colors.white, size: 32),
              ),
              const SizedBox(height: 20),
              const Text(
                '가입이 완료되었습니다!',
                style: TextStyle(
                  color: Color(0xFF0D0D0D),
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Route:Up과 함께 성장 여정을 시작해보세요.',
                style: TextStyle(
                  color: Color(0xFF8A8A8A),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MainScreen(
                          role: widget.data.role,
                          userName: widget.data.name,
                          userId: _signupUserId,
                        ),
                      ),
                          (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E3192),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    '시작하기',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Gender selection card ──
class _GenderCard extends StatelessWidget {
  final bool selected;
  final Color avatarColor;
  final IconData avatarIcon;
  final String label;
  final String desc;
  final VoidCallback onTap;

  const _GenderCard({
    required this.selected,
    required this.avatarColor,
    required this.avatarIcon,
    required this.label,
    required this.desc,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFF0FFF4)
              : const Color(0xFFF8F8FA),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? const Color(0xFF34C759)
                : const Color(0xFFEEEEF0),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: avatarColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(avatarIcon, color: avatarColor, size: 32),
            ),
            const SizedBox(width: 16),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Color(0xFF1A1A2E),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: const TextStyle(
                      color: Color(0xFF9A9A9A),
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            // Check
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected
                    ? const Color(0xFF34C759)
                    : Colors.transparent,
                border: Border.all(
                  color: selected
                      ? const Color(0xFF34C759)
                      : const Color(0xFFD0D0D0),
                  width: 2,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check_rounded,
                  color: Colors.white, size: 18)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}