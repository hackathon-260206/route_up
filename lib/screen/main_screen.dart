import 'package:flutter/material.dart';
import 'dashboard_mentee_tab.dart';
import 'dashboard_mentor_tab.dart';
import 'list_tab.dart';
import 'roadmap_tab.dart';
import 'profile_tab.dart';

class MainScreen extends StatefulWidget {
  /// 'mentee' or 'mentor'
  final String role;
  final String userName;
  final int userId;

  const MainScreen({
    super.key,
    required this.role,
    this.userName = '이름',
    this.userId = 0,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  bool get _isMentor => widget.role == 'mentor';

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      // Tab 0: Dashboard (role-dependent)
      _isMentor
          ? DashboardMentorTab(userName: widget.userName)
          : DashboardMenteeTab(userName: widget.userName),
      // Tab 1: List (counterpart)
      ListTab(isMentor: _isMentor),
      // Tab 2: Roadmap
      const RoadmapTab(),
      // Tab 3: Profile
      ProfileTab(role: widget.role, userId: widget.userId),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Color(0xFFF0F0F0), width: 1),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(0, Icons.insert_chart_outlined_rounded, '대시보드'),
                _navItem(
                    1,
                    _isMentor
                        ? Icons.people_outline_rounded
                        : Icons.forum_outlined,
                    _isMentor ? '멘티' : '멘토'),
                _navItem(2, Icons.route_rounded, '로드맵'),
                _navItem(3, Icons.person_outline_rounded, '프로필'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _currentIndex = index),
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color:
                isActive ? const Color(0xFF2E3192) : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                size: 24,
                color: isActive ? Colors.white : const Color(0xFFAAAAAA),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive
                    ? const Color(0xFF2E3192)
                    : const Color(0xFFAAAAAA),
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}