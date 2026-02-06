import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../vo/signup_data.dart';
import 'join_base_scaffold.dart';
import 'join_page_route.dart';
import 'join_screen_2.dart';

class JoinScreen1 extends StatefulWidget {
  const JoinScreen1({super.key});

  @override
  State<JoinScreen1> createState() => _JoinScreen1State();
}

class _JoinScreen1State extends State<JoinScreen1> {
  final SignupData _data = SignupData();
  String _selectedRole = '';

  @override
  Widget build(BuildContext context) {
    return JoinBaseScaffold(
      step: 1,
      title: 'Route:Up에 오신 것을 환영합니다!\n당신의 역할을 선택해주세요.',
      subtitle: '멘티 또는 멘토 중 하나를 선택하면, 맞춤형 추천과 온보딩을 제공해 드릴게요.',
      buttonEnabled: _selectedRole.isNotEmpty,
      bottomHint: '역할 선택 후 계속 진행할 수 있어요.',
      onNext: () {
        _data.role = _selectedRole;
        Navigator.push(context, joinPageRoute(JoinScreen2(data: _data)));
      },
      body: Row(
        children: [
          Expanded(
            child: _RoleCard(
              selected: _selectedRole == 'mentee',
              icon: _buildMenteeIcon(),
              label: '멘티로 시작하기',
              desc: '진로, 취업, 성장에 대한\n1:1 멘토링을 받아보세요.',
              onTap: () => setState(() => _selectedRole = 'mentee'),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _RoleCard(
              selected: _selectedRole == 'mentor',
              icon: _buildMentorIcon(),
              label: '멘토로 시작하기',
              desc: '당신의 경험과 인사이트로\n누군가의 경로를 밝혀주세요.',
              onTap: () => setState(() => _selectedRole = 'mentor'),
            ),
          ),
        ],
      ),
    );
  }

  // ── 3D-style clay mentee icon ──
  Widget _buildMenteeIcon() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0F0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Body
            Positioned(
              bottom: 8,
              child: Container(
                width: 36,
                height: 30,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFB5B5),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            // Head
            Positioned(
              top: 10,
              child: Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFD4C4),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            // Blush
            Positioned(
              top: 28,
              left: 20,
              child: Container(
                width: 8,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF9B9B).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            Positioned(
              top: 28,
              right: 20,
              child: Container(
                width: 8,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF9B9B).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── 3D-style clay mentor icon ──
  Widget _buildMentorIcon() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xFF2E3192),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Light bulb
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD54F),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD54F).withOpacity(0.4),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            // Podium
            Container(
              width: 28,
              height: 18,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
              ),
            ),
            Container(
              width: 36,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Selectable role card ──
class _RoleCard extends StatelessWidget {
  final bool selected;
  final Widget icon;
  final String label;
  final String desc;
  final VoidCallback onTap;

  const _RoleCard({
    required this.selected,
    required this.icon,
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
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 12),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFF0F0FF)
              : const Color(0xFFF8F8FA),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? const Color(0xFF5B5FC7)
                : const Color(0xFFEEEEF0),
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            icon,
            const SizedBox(height: 18),
            Text(
              label,
              style: TextStyle(
                color: const Color(0xFF1A1A2E),
                fontSize: 15,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF9A9A9A),
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.5,
                letterSpacing: -0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}