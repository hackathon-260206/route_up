import 'package:flutter/material.dart';
import 'dart:io' show Platform;
import 'package:flutter/cupertino.dart';
import '../http/api_service.dart';
import 'profile_update.dart';
import 'splash_screen.dart';

class ProfileTab extends StatelessWidget {
  final String role;
  final int userId;
  const ProfileTab({super.key, this.role = 'mentee', this.userId = 0});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F0FF),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF5B5FC7), width: 3),
              ),
              child: const Icon(Icons.person, color: Color(0xFF5B5FC7), size: 44),
            ),
            const SizedBox(height: 16),
            const Text('사용자 이름',
                style: TextStyle(
                    color: Color(0xFF0D0D0D), fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            const Text('user@email.com',
                style: TextStyle(color: Color(0xFF8A8A8A), fontSize: 14)),
            const SizedBox(height: 32),
            _menuItem(context, Icons.edit_outlined, '프로필 수정', onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfileUpdateScreen(role: role, userId: userId)),
              );
            }),
            _menuItem(context, Icons.notifications_none_rounded, '알림 설정'),
            _menuItem(context, Icons.lock_outline_rounded, '비밀번호 변경'),
            _menuItem(context, Icons.help_outline_rounded, '고객 지원'),
            _menuItem(context, Icons.info_outline_rounded, '서비스 정보'),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => _showLogoutConfirm(context),
                child: const Text('로그아웃',
                    style: TextStyle(
                        color: Color(0xFFFF3B30),
                        fontSize: 15,
                        fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _menuItem(BuildContext context, IconData icon, String label,
      {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
            color: const Color(0xFFF8F8FA), borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          Icon(icon, color: const Color(0xFF5A5A5A), size: 22),
          const SizedBox(width: 14),
          Text(label,
              style: const TextStyle(
                  color: Color(0xFF1A1A2E), fontSize: 15, fontWeight: FontWeight.w500)),
          const Spacer(),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFFCCCCCC), size: 22),
        ]),
      ),
    );
  }

  static void _showLogoutConfirm(BuildContext context) {
    if (Platform.isIOS) {
      showCupertinoDialog(
        context: context,
        builder: (_) => CupertinoAlertDialog(
          title: const Text('로그아웃'),
          content: const Text('정말 로그아웃 하시겠어요?'),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              child: const Text('취소'),
              onPressed: () => Navigator.pop(context),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              child: const Text('로그아웃'),
              onPressed: () {
                Navigator.pop(context);
                _executeLogout(context);
              },
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18)),
          title: const Text('로그아웃',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          content: const Text('정말 로그아웃 하시겠어요?',
              style: TextStyle(color: Color(0xFF5A5A5A), fontSize: 15)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('취소',
                  style: TextStyle(
                      color: Color(0xFF8A8A8A), fontWeight: FontWeight.w600)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _executeLogout(context);
              },
              child: const Text('로그아웃',
                  style: TextStyle(
                      color: Color(0xFFFF3B30), fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      );
    }
  }

  static Future<void> _executeLogout(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: Color(0xFF2E3192)),
      ),
    );

    await ApiService.logout();

    if (Navigator.of(context).canPop()) Navigator.of(context).pop();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const SplashScreen()),
          (route) => false,
    );
  }
}